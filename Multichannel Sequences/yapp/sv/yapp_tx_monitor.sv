class yapp_tx_monitor extends uvm_monitor;

    `uvm_component_utils(yapp_tx_monitor)

    virtual yapp_if vif;

    // Collected Data handle
    yapp_packet pkt;

    // Count packets collected
    int num_pkt_col;

    uvm_analysis_port #(yapp_packet) item_collected_port;
    
    function new(string name, uvm_component parent);
        super.new(name,parent);
        item_collected_port = new("item_collected_port",this);
    endfunction

    function void connect_phase(uvm_phase phase);
        if (!yapp_vif_config::get(this,"","vif",vif)) begin
            `uvm_error("no_vif", {"vif not set for: ", get_full_name()})
        end
    endfunction
    
    task run_phase(uvm_phase phase);

        //`uvm_info("MON","You are in Monitor",UVM_LOW)
        @(posedge vif.reset)
        @(negedge vif.reset)
        `uvm_info(get_type_name(),"Detected Reset Done", UVM_MEDIUM)

        forever begin

            pkt = yapp_packet::type_id::create("pkt",this);

            fork 
                vif.collect_packet(pkt.length, pkt.addr, pkt.payload, pkt.parity);
                 // trigger transaction at start of packet
                @(posedge vif.monstart) void'(begin_tr(pkt, "Monitor_YAPP_Packet"));
            join

            pkt.parity_type = (pkt.parity == pkt.calc_parity()) ? GOOD_PARITY : BAD_PARITY;
            // End transaction recording
            end_tr(pkt);
            `uvm_info(get_type_name(), $sformatf("Packet Collected :\n%s", pkt.sprint()), UVM_LOW)
            item_collected_port.write(pkt);
            num_pkt_col++;
        end

    endtask
    
    function void start_of_simulation_phase(uvm_phase phase);
        `uvm_info(get_type_name(), {"simulation starts for: ", get_full_name()}, UVM_HIGH)
    endfunction

    // UVM report_phase
    function void report_phase(uvm_phase phase);
        `uvm_info(get_type_name(), $sformatf("Report: YAPP Monitor Collected %0d Packets", num_pkt_col), UVM_LOW)
    endfunction

endclass