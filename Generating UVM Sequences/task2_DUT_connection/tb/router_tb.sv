class router_tb extends uvm_env;

   yapp_env uvc_env;

  `uvm_component_utils(router_tb)
    function new(string name,uvm_component parent);
        super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info("MSG","build phase of the testbench (uvm_env) is being executed",UVM_HIGH)
        uvc_env = yapp_env::type_id::create("uvc_env",this);
    endfunction

endclass