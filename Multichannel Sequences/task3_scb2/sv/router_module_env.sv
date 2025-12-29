class router_module_env extends uvm_env;

`uvm_component_utils(router_module_env)

router_scoreboard sb;
router_reference refr;

function new(string name, uvm_component parent);
    super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sb = router_scoreboard::type_id::create("sb",this);
    refr = router_reference::type_id::create("refr",this);
endfunction

function void connect_phase(uvm_phase phase);
    refr.sb_out.connect(sb.sb_yapp_in);
endfunction

endclass