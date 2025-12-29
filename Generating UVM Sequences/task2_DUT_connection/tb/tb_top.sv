module tb_top;
// import the UVM library
// include the UVM macros
 import uvm_pkg::*;
`include "uvm_macros.svh"
// import the YAPP package
import yapp_pkg::*;
// generate 5 random packets and use the print method
// to display the results
`include "router_tb.sv"
`include "router_test_lib.sv"

hw_top hw();

initial begin
    yapp_vif_config::set(null,"*","vif",hw.in0);
    run_test();
end

endmodule
