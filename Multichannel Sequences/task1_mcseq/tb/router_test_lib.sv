class base_test extends uvm_test;

    `uvm_component_utils(base_test)

    router_tb tb;

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

   virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info("MSG", "build phase of test (uvm_test) is being executed", UVM_HIGH)
        //uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_5_packets::get_type());
        uvm_config_int::set( this, "*", "recording_detail", 1);
        tb = router_tb::type_id::create("tb", this);
    endfunction

    function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_topology();
    endfunction

   task run_phase(uvm_phase phase);
      uvm_objection obj = phase.get_objection();
      obj.set_drain_time(this, 200ns);
   endtask

    function void check_phase(uvm_phase phase);
        check_config_usage();
    endfunction

endclass

// class test2 extends base_test;
//     `uvm_component_utils(test2)
//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction
// endclass

// class short_packet_test extends base_test;

//     `uvm_component_utils(short_packet_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_5_packets::get_type());
//     endfunction

// endclass

// class set_config_test extends base_test;

//     `uvm_component_utils(set_config_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         //tb.uvc_env.agent.is_active = UVM_PASSIVE;
//         uvm_config_int::set(this, "tb.uvc_env.agent", "is_active", UVM_PASSIVE);
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_5_packets::get_type());        
//     endfunction

// endclass

// class incr_payload_test extends base_test;

// `uvm_component_utils(incr_payload_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_incr_payload_seq::get_type());
//     endfunction

// endclass

// class exhaustive_seq_test extends base_test;

// `uvm_component_utils(exhaustive_seq_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_exhaustive_seq::get_type());
//     endfunction

// endclass

// class yapp_012_test extends base_test;

// `uvm_component_utils(yapp_012_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_012_seq::get_type());
//     endfunction

// endclass

class simple_test extends base_test;

`uvm_component_utils(simple_test)

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
        uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_012_seq::get_type());
        uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
        uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
    endfunction

endclass

class test_uvc_integration extends base_test;

`uvm_component_utils(test_uvc_integration)

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
        uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",uvcs_tx_seq::get_type());
        uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
        uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
        uvm_config_wrapper::set(this, "tb.hbus.masters[0].sequencer.run_phase","default_sequence", hbus_small_packet_seq::get_type());
    endfunction

endclass

class m_ch_test extends base_test;

`uvm_component_utils(m_ch_test)

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
        uvm_config_wrapper::set(this,"tb.mcseqr.run_phase","default_sequence",router_simple_mcseq::get_type());
        //uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_012_seq::get_type());
        uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
        uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());

    endfunction

endclass