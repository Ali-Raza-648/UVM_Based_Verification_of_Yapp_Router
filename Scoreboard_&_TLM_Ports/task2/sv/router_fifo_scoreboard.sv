typedef enum bit {EQUALITY, UVM} comp_t;

class router_fifo_scoreboard extends uvm_scoreboard;

`uvm_component_utils(router_fifo_scoreboard)

   uvm_tlm_analysis_fifo #(yapp_packet) yapp_fifo;
   uvm_tlm_analysis_fifo #(hbus_transaction) hbus_fifo;
   uvm_tlm_analysis_fifo #(channel_packet) ch0_fifo;
   uvm_tlm_analysis_fifo #(channel_packet) ch1_fifo;
   uvm_tlm_analysis_fifo #(channel_packet) ch2_fifo;

    comp_t comparer_policy = EQUALITY;

    int packets_dropped, bad_addr_packets, large_packets;
    int matched,failed;

    bit [7:0] max_pktsize_reg;
    bit [7:0] router_enable_reg;   

    function new(string name, uvm_component parent);
        super.new(name,parent);
        yapp_fifo = new("yapp_fifo",this);
        hbus_fifo = new("hbus_fifo",this);
        ch0_fifo = new("ch0_fifo",this);
        ch1_fifo = new("ch1_fifo",this);
        ch2_fifo = new("ch2_fifo",this);
    endfunction

      // custom packet compare function using inequality operators
    function bit comp_equal (input yapp_packet yp, input channel_packet cp);
        // returns first mismatch only
        if (yp.addr != cp.addr) begin
            `uvm_error("PKT_COMPARE",$sformatf("Address mismatch YAPP %0d Chan %0d",yp.addr,cp.addr))
            return(0);
        end
        if (yp.length != cp.length) begin
            `uvm_error("PKT_COMPARE",$sformatf("Length mismatch YAPP %0d Chan %0d",yp.length,cp.length))
            return(0);
        end
        foreach (yp.payload [i])
            if (yp.payload[i] != cp.payload[i]) begin
            `uvm_error("PKT_COMPARE",$sformatf("Payload[%0d] mismatch YAPP %0d Chan %0d",i,yp.payload[i],cp.payload[i]))
            return(0);
            end
        if (yp.parity != cp.parity) begin
            `uvm_error("PKT_COMPARE",$sformatf("Parity mismatch YAPP %0d Chan %0d",yp.parity,cp.parity))
            return(0);
        end
        return(1);
    endfunction

    function bit comp_uvm(input yapp_packet yp, channel_packet cp, uvm_comparer comparer = null);
        string str;
        if (comparer == null)
	    comparer = new();
        comp_uvm = comparer.compare_field("addr", yp.addr, cp.addr, 2);
        comp_uvm &= comparer.compare_field("length", yp.length, cp.length, 6);
        foreach (yp.payload[i]) begin
	        str.itoa(i);
	        comp_uvm &= comparer.compare_field({"payload[", str,"]"}, yp.payload[i], cp.payload[i], 8);
        end
        comp_uvm &= comparer.compare_field("parity", yp.parity, cp.parity, 8);
    endfunction

    task run_phase(uvm_phase phase);

        fork

        check_packet();
        reg_updation();

        join

    endtask 

    task reg_updation();

    hbus_transaction packet;

        forever begin 

            hbus_fifo.get_peek_export.get(packet);

            `uvm_info(get_type_name(), $sformatf("Received HBUS Transaction: \n%s", packet.sprint()),UVM_MEDIUM)

            case (packet.haddr)
            'h1000: max_pktsize_reg = packet.hdata;
            'h1001: router_enable_reg = packet.hdata;
            endcase

        end

    endtask

    task check_packet();
        yapp_packet sb_packet;

        channel_packet cp;

        bit compare;

        bit valid;

        forever begin

        do begin

            yapp_fifo.get_peek_export.get(sb_packet);

            `uvm_info(get_type_name(), $sformatf("Received Input YAPP Packet: \n%s", sb_packet.sprint()),UVM_LOW)

            valid = 1'b1;

            if (sb_packet.addr == 3) begin

                bad_addr_packets++;
                packets_dropped++;
                `uvm_info(get_type_name(), "YAPP Packet Dropped [BAD ADDRESS]", UVM_LOW)
                valid = 1'b0;
            end 
            
            // else if ((router_enable_reg != 0) && (sb_packet.length <= max_pktsize_reg)) begin

            //     sb_out.write(sb_packet);
            //     packets_forwarded++;
            //     `uvm_info(get_type_name(), "Sent YAPP Packet to Scoreboard", UVM_LOW)

            // end 
            
            else if ((router_enable_reg != 0) && (sb_packet.length > max_pktsize_reg)) begin

                large_packets++;
                packets_dropped++;
                `uvm_info(get_type_name(), "YAPP Packet Dropped [OVERSIZED]", UVM_LOW)
                valid = 1'b0;
            end 

            else if (router_enable_reg == 0) begin
                packets_dropped++;
                `uvm_info(get_type_name(), "YAPP Packet Dropped [DISABLED]", UVM_LOW)
                valid = 1'b0;
            end
        end

        while (valid == 1'b0);

        case (sb_packet.addr)

            0:ch0_fifo.get_peek_export.get(cp);
            1:ch1_fifo.get_peek_export.get(cp);
            2:ch2_fifo.get_peek_export.get(cp);
            
        endcase

        `uvm_info(get_type_name(), "Scoreboard: Packet got from ch analysis fifo", UVM_LOW)

        if (comparer_policy == UVM)
	        compare = comp_uvm(sb_packet, cp);
        else

        compare = comp_equal(sb_packet,cp);

        if (compare) begin
	        `uvm_info(get_type_name(), $sformatf("Scoreboard Compare Match: Channel 2 received CORRECT packet: \n%s", cp.sprint()), UVM_HIGH)
	        matched++;
        end else begin
	        `uvm_warning(get_type_name(), $sformatf("Scoreboard Error [MISMATCH]: Channel 2 received WRONG packet: \nExpected:\n%s\nGot:\n%s",sb_packet.sprint(), cp.sprint()))
	        failed++;
        end        

        end

    endtask

    function void check_phase(uvm_phase phase);
    
        `uvm_info(get_type_name(), "Scoreboard: Checking Router Scoreboard", UVM_LOW)
        
        if (yapp_fifo.is_empty() && ch0_fifo.is_empty() && ch1_fifo.is_empty() && ch2_fifo.is_empty())

            `uvm_info(get_type_name(), "Check:\n\n   Router Scoreboard Empty!\n", UVM_LOW)

        else

        `uvm_error(get_type_name(), $sformatf("Check:\n\nWARNING: Router Scoreboard FIFO's NOT Empty:\n    YAPP : %0d     Ch0 : %0d     Ch1 : %0d     Ch2 : %0d" , yapp_fifo.size(), ch0_fifo.size(), ch1_fifo.size(), ch2_fifo.size()))
    
    endfunction

    function void report_phase(uvm_phase phase);

    `uvm_info(get_type_name(), $sformatf(
              "Report:\n  Packet Statistics: \n     Packets Dropped:   %0d\n     Bad Address Packets: %0d\n     Oversized Packets: %0d\n",
              packets_dropped,
              bad_addr_packets,
              large_packets
              ), UVM_LOW)

    `uvm_info(get_type_name(), $sformatf("Scoreboard Statistics:\nReceived \t Failed \t Matched\n \t %0d \t %0d \t %0d",	failed+matched, failed, matched), UVM_LOW)
        
        if ((failed) > 0)  
	        `uvm_error(get_type_name(), "Simulation FAILED!")
        else
	        `uvm_info(get_type_name(), "Simulation PASSED!", UVM_NONE)

   endfunction

endclass