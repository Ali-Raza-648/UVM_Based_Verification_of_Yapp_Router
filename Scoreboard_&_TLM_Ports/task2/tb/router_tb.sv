class router_tb extends uvm_env;
    `uvm_component_utils(router_tb)
   yapp_env uvc_env;

   channel_env ch0;
   channel_env ch1;
   channel_env ch2;

   hbus_env hbus;

   clock_and_reset_env clk_rst;

   router_mcsequencer mcseqr;

//    router_scoreboard sb;

//    router_reference refr;

    router_fifo_scoreboard sb_f;

//   `uvm_component_utils(router_tb)

    function new(string name,uvm_component parent);
        super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);
        `uvm_info("MSG","build phase of the testbench (uvm_env) is being executed",UVM_HIGH)

        uvm_config_int::set(this,"ch0","channel_id",0);
        uvm_config_int::set(this,"ch1","channel_id",1);
        uvm_config_int::set(this,"ch2","channel_id",2);

        uvm_config_int::set(this,"hbus","num_masters",1);
        uvm_config_int::set(this,"hbus","num_slaves",0);

        uvc_env = yapp_env::type_id::create("uvc_env",this);

        ch0= channel_env::type_id::create("ch0",this);
        ch1= channel_env::type_id::create("ch1",this);
        ch2= channel_env::type_id::create("ch2",this);

        hbus= hbus_env::type_id::create("hbus",this);

        clk_rst= clock_and_reset_env::type_id::create("clk_rst",this);
        mcseqr= router_mcsequencer::type_id::create("mcseqr",this);

        sb_f = router_fifo_scoreboard::type_id::create("sb_f",this);
        // refr = router_reference::type_id::create("refr",this);
        // r_env = router_module_env::type_id::create("r_env",this);

    endfunction

    virtual function void connect_phase(uvm_phase phase);
         
        mcseqr.hbus_seqr = hbus.masters[0].sequencer;
        mcseqr.yapp_seqr = uvc_env.agent.sequencer;


        //uvc_env.agent.monitor.item_collected_port.connect(sb.sb_yapp_in);

        hbus.masters[0].monitor.item_collected_port.connect(sb_f.hbus_fifo.analysis_export);
        uvc_env.agent.monitor.item_collected_port.connect(sb_f.yapp_fifo.analysis_export);
        ch0.rx_agent.monitor.item_collected_port.connect(sb_f.ch0_fifo.analysis_export);
        ch1.rx_agent.monitor.item_collected_port.connect(sb_f.ch1_fifo.analysis_export);
        ch2.rx_agent.monitor.item_collected_port.connect(sb_f.ch2_fifo.analysis_export);

    endfunction

endclass