class router_simple_mcseq extends uvm_sequence;

`uvm_object_utils(router_simple_mcseq)

`uvm_declare_p_sequencer(router_mcsequencer)

    yapp_012_seq y_012;
    six_yapp_seq y_s_rnd;

    hbus_small_packet_seq h_sp;
    hbus_set_default_regs_seq h_sdr;
    hbus_read_max_pkt_seq h_rmp;

    function new(string name = "router_simple_mcseq");
        super.new(name);
    endfunction

    task pre_body();
        uvm_phase phase;
        `ifdef UVM_VERSION_1_2
        phase = get_starting_phase();
        `else
        phase = starting_phase;
        `endif

        if (phase != null) begin
            phase.raise_objection(this, get_type_name());
            `uvm_info(get_type_name(), "raise objection", UVM_MEDIUM)
        end
    endtask

    task body();

        `uvm_info(get_type_name(), "In router_simple_mcseq Sequence", UVM_LOW)

        `uvm_do_on(h_sp,p_sequencer.hbus_seqr)
        `uvm_do_on(h_rmp,p_sequencer.hbus_seqr)

        // Sequence stores read value in property max_pkt_reg
        `uvm_info(get_type_name(), $sformatf("router MAXPKTSIZE register read: %0h", h_rmp.max_pkt_reg), UVM_LOW)


        `uvm_do_on(y_012,p_sequencer.yapp_seqr)
        `uvm_do_on(y_012,p_sequencer.yapp_seqr)

        `uvm_do_on(h_sdr,p_sequencer.hbus_seqr)
        `uvm_do_on(h_rmp,p_sequencer.hbus_seqr)

        // Sequence stores read value in property max_pkt_reg
        `uvm_info(get_type_name(), $sformatf("router MAXPKTSIZE register read: %0h", h_rmp.max_pkt_reg), UVM_LOW)

        `uvm_do_on(y_s_rnd,p_sequencer.yapp_seqr)

    endtask

    task post_body();
        uvm_phase phase;
        `ifdef UVM_VERSION_1_2
        phase = get_starting_phase();
        `else
        phase = starting_phase;
        `endif

        if (phase != null) begin 
            phase.drop_objection(this,get_type_name());
            `uvm_info(get_type_name(),"drop_objection",UVM_MEDIUM)
        end
    endtask

endclass