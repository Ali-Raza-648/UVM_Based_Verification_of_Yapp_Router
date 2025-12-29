module tb_top;
// import the UVM library
// include the UVM macros
 import uvm_pkg::*;
`include "uvm_macros.svh"
// import the YAPP package
import yapp_pkg::*;
import channel_pkg::*;
import clock_and_reset_pkg::*;
import hbus_pkg::*;

// generate 5 random packets and use the print method
// to display the results

`include "router_mcsequencer.sv"
`include "router_mcseqs_lib.sv"

`include "router_fifo_scoreboard.sv"

//import router_module::*;

`include "router_tb.sv"
`include "router_test_lib.sv"

hw_top hw();

initial begin

    yapp_vif_config::set(null,"*","vif",hw.in0);

    channel_vif_config::set(null,"*.tb.ch0.*","vif",hw.in_ch0);
    channel_vif_config::set(null,"*.tb.ch1.*","vif",hw.in_ch1);
    channel_vif_config::set(null,"*.tb.ch2.*","vif",hw.in_ch2);

    clock_and_reset_vif_config::set(null,"*.tb.clk_rst.*","vif",hw.in1);

    hbus_vif_config::set(null,"*.tb.hbus.*","vif",hw.in_hbus);
    
    run_test();
end

endmodule
