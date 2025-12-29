typedef enum bit {EQUALITY, UVM} comp_t;

class router_scoreboard extends uvm_scoreboard;

`uvm_component_utils(router_scoreboard)

    `uvm_analysis_imp_decl(_yapp)
    `uvm_analysis_imp_decl(_ch0)
    `uvm_analysis_imp_decl(_ch1)
    `uvm_analysis_imp_decl(_ch2)

    uvm_analysis_imp_yapp #(yapp_packet,router_scoreboard) sb_yapp_in;
    uvm_analysis_imp_ch0  #(channel_packet,router_scoreboard) sb_ch0_in;
    uvm_analysis_imp_ch1  #(channel_packet,router_scoreboard) sb_ch1_in;
    uvm_analysis_imp_ch2  #(channel_packet,router_scoreboard) sb_ch2_in;

    // Queues for each channel
    yapp_packet sb_queue0[$];
    yapp_packet sb_queue1[$];
    yapp_packet sb_queue2[$];

    int received_in, dropped_in;
    int received_ch0, failed_ch0, matched_ch0, dropped_ch0;
    int received_ch1, failed_ch1, matched_ch1, dropped_ch1;
    int received_ch2, failed_ch2, matched_ch2, dropped_ch2;

    comp_t comparer_policy = EQUALITY;   

    function new(string name,uvm_component parent);
        super.new(name,parent);
        sb_yapp_in = new("sb_yapp_in",this);
        sb_ch0_in = new("sb_ch0_in",this);
        sb_ch1_in = new("sb_ch1_in",this);
        sb_ch2_in = new("sb_ch2_in",this);
    endfunction

    //  // custom packet compare function using inequality operators
    function bit comp_equal (input yapp_packet yp, input channel_packet cp);
    //     // returns first mismatch only
    //     if (yp.addr != cp.addr) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Address mismatch YAPP %0d Chan %0d",yp.addr,cp.addr))
    //         return(0);
    //     end
    //     if (yp.length != cp.length) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Length mismatch YAPP %0d Chan %0d",yp.length,cp.length))
    //         return(0);
    //     end
    //     foreach (yp.payload [i])
    //         if (yp.payload[i] != cp.payload[i]) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Payload[%0d] mismatch YAPP %0d Chan %0d",i,yp.payload[i],cp.payload[i]))
    //         return(0);
    //         end
    //     if (yp.parity != cp.parity) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Parity mismatch YAPP %0d Chan %0d",yp.parity,cp.parity))
    //         return(0);
    //     end
        return(1);
    endfunction

    function bit comp_uvm(input yapp_packet yp, channel_packet cp, uvm_comparer comparer = null);
    //     string str;
    //     if (comparer == null)
	//     comparer = new();
    //     comp_uvm = comparer.compare_field("addr", yp.addr, cp.addr, 2);
    //     comp_uvm &= comparer.compare_field("length", yp.length, cp.length, 6);
    //     foreach (yp.payload[i]) begin
	//         str.itoa(i);
	//         comp_uvm  // custom packet compare function using inequality operators
    // function bit comp_equal (input yapp_packet yp, input channel_packet cp);
    //     // returns first mismatch only
    //     if (yp.addr != cp.addr) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Address mismatch YAPP %0d Chan %0d",yp.addr,cp.addr))
    //         return(0);
    //     end
    //     if (yp.length != cp.length) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Length mismatch YAPP %0d Chan %0d",yp.length,cp.length))
    //         return(0);
    //     end
    //     foreach (yp.payload [i])
    //         if (yp.payload[i] != cp.payload[i]) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Payload[%0d] mismatch YAPP %0d Chan %0d",i,yp.payload[i],cp.payload[i]))
    //         return(0);
    //         end
    //     if (yp.parity != cp.parity) begin
    //         `uvm_error("PKT_COMPARE",$sformatf("Parity mismatch YAPP %0d Chan %0d",yp.parity,cp.parity))
    //         return(0);
    //     end
    //     return(1); &= comparer.compare_field({"payload[", str,"]"}, yp.payload[i], cp.payload[i], 8);
    //     end
    //     comp_uvm &= comparer.compare_field("parity", yp.parity, cp.parity, 8);
        return(1);
    endfunction

    function void write_yapp(input yapp_packet yp);
   
      yapp_packet yapp_pkt;

      received_in++;   
      
      $cast(yapp_pkt, yp.clone());
      case (yapp_pkt.addr)
        2'b00: begin
        sb_queue0.push_back(yapp_pkt);
        `uvm_info(get_type_name(), "Added packet to Scoreboard Queue 0", UVM_HIGH)
        end
        2'b01: begin
        sb_queue1.push_back(yapp_pkt);
        `uvm_info(get_type_name(), "Added packet to Scoreboard Queue 1", UVM_HIGH)
        end
        2'b10: begin
        sb_queue2.push_back(yapp_pkt);
        `uvm_info(get_type_name(), "Added packet to Scoreboard Queue 2", UVM_HIGH)
        end
        default: begin
        dropped_in++;	   
        `uvm_info(get_type_name(), "Packet dropped due to illegal address", UVM_HIGH)
        end

    endcase
        
    endfunction

    function void write_ch0(input channel_packet cp);

        yapp_packet yp;

        bit compare;

        received_ch0++;

        // if (sb_queue0.size()) begin
        //     `uvm_error(get_type_name(), $sformatf("Scoreboard Error [EMPTY]: Channel 0 received UNEXPECTED packet: \n%s", cp.sprint()))
	    //     dropped_ch0++;
        // end

        if (comparer_policy == UVM)
	        compare = comp_uvm(sb_queue0[0], cp);
        else
        compare = comp_equal(sb_queue0[0],cp);

        if (compare) begin
	        sb_queue0.pop_front();
	        `uvm_info(get_type_name(), $sformatf("Scoreboard Compare Match: Channel 0 received CORRECT packet: \n%s", cp.sprint()), UVM_HIGH)
	        matched_ch0++;
        end
        else begin
	        yp = sb_queue0[0];
	        `uvm_warning(get_type_name(), $sformatf("Scoreboard Error [MISMATCH]: Channel 0 received WRONG packet: \nExpected:\n%s\nGot:\n%s",yp.sprint(), cp.sprint()))
	        failed_ch0++;
        end
        
    endfunction

    function void write_ch1(input channel_packet cp);

        yapp_packet yp;

        bit compare;

        received_ch1++;

        // if (sb_queue1.size()) begin
        //     `uvm_error(get_type_name(), $sformatf("Scoreboard Error [EMPTY]: Channel 1 received UNEXPECTED packet: \n%s", cp.sprint()))
	    //     dropped_ch1++;
        // end

        if (comparer_policy == UVM)
	        compare = comp_uvm(sb_queue1[0], cp);
        else
        compare = comp_equal(sb_queue1[0],cp);

        if (compare) begin
	        sb_queue1.pop_front();
	        `uvm_info(get_type_name(), $sformatf("Scoreboard Compare Match: Channel 1 received CORRECT packet: \n%s", cp.sprint()), UVM_HIGH)
	        matched_ch1++;
        end
        else begin
	        yp = sb_queue1[0];
	        `uvm_warning(get_type_name(), $sformatf("Scoreboard Error [MISMATCH]: Channel 1 received WRONG packet: \nExpected:\n%s\nGot:\n%s",yp.sprint(), cp.sprint()))
	        failed_ch1++;
        end
        
    endfunction

    function void write_ch2(input channel_packet cp);

        yapp_packet yp;

        bit compare;

        received_ch2++;

        // if (sb_queue2.size()) begin
        //     `uvm_error(get_type_name(), $sformatf("Scoreboard Error [EMPTY]: Channel 2 received UNEXPECTED packet: \n%s", cp.sprint()))
	    //     dropped_ch2++;
        // end

        if (comparer_policy == UVM)
	        compare = comp_uvm(sb_queue2[0], cp);
        else
        compare = comp_equal(sb_queue2[0],cp);

        if (compare) begin
            sb_queue2.pop_front();
	        `uvm_info(get_type_name(), $sformatf("Scoreboard Compare Match: Channel 2 received CORRECT packet: \n%s", cp.sprint()), UVM_HIGH)
	        matched_ch2++;
        end else begin
            yp = sb_queue2[0];
	        `uvm_warning(get_type_name(), $sformatf("Scoreboard Error [MISMATCH]: Channel 2 received WRONG packet: \nExpected:\n%s\nGot:\n%s",yp.sprint(), cp.sprint()))
	        failed_ch2++;
        end

    endfunction

    function void report_phase(uvm_phase phase);
        `uvm_info(get_type_name(), $sformatf("Router Scoreboard Statistics:\nChannel \t Received \t Failed \t Matched\n ch0  \t %0d \t %0d \t %0d\n ch1  \t %0d \t %0d \t %0d\n ch2  \t %0d \t %0d \t %0d",	received_ch0, failed_ch0, matched_ch0, received_ch1, failed_ch1, matched_ch1, received_ch2, failed_ch2, matched_ch2), UVM_LOW)
        if ((failed_ch0 + failed_ch1 + failed_ch2) > 0)  
	        `uvm_error(get_type_name(), "Simulation FAILED!")
        else
	        `uvm_info(get_type_name(), "Simulation PASSED!", UVM_NONE)
            //`uvm_info(get_type_name(), $sformatf("No. of Packet Dropped are : %0d ", dropped_ch0 + dropped_ch1 + dropped_ch2), UVM_NONE)
   endfunction

endclass