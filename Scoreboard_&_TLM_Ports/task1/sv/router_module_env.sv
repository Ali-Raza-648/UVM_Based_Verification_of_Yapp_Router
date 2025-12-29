class router_module_env extends uvm_env;

`uvm_component_utils(router_module_env)

uvm_analysis_export #(hbus_transaction) hbus_exp;
uvm_analysis_export #(yapp_packet) yapp_exp;

uvm_analysis_export #(channel_packet) ch0_exp;
uvm_analysis_export #(channel_packet) ch1_exp;
uvm_analysis_export #(channel_packet) ch2_exp;

router_scoreboard sb;
router_reference refr;

function new(string name, uvm_component parent);
    super.new(name,parent);
    hbus_exp = new("hbus_exp",this);
    yapp_exp = new("yapp_exp",this);
    ch0_exp = new("ch0_exp",this);
    ch1_exp = new("ch1_exp",this);
    ch2_exp = new("ch2_exp",this);
endfunction

function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sb = router_scoreboard::type_id::create("sb",this);
    refr = router_reference::type_id::create("refr",this);
endfunction

function void connect_phase(uvm_phase phase);
    hbus_exp.connect(refr.hbus_in);
    yapp_exp.connect(refr.yapp_in);
    ch0_exp.connect(sb.sb_ch0_in);
    ch1_exp.connect(sb.sb_ch1_in);
    ch2_exp.connect(sb.sb_ch2_in);
    refr.sb_out.connect(sb.sb_yapp_in);
endfunction

endclass