/*-----------------------------------------------------------------
File name     : hw_top.sv
Developers    : Kathleen Meade, Brian Dickinson
Created       : 01/04/11
Description   : lab06_vif hardware top module for acceleration
              : Instantiates clock generator and YAPP interface only for testing - no DUT
Notes         : From the Cadence "SystemVerilog Accelerated Verification with UVM" training
-------------------------------------------------------------------
Copyright Cadence Design Systems (c)2015
-----------------------------------------------------------------*/

module hw_top;

  // Clock and reset signals
  logic [31:0]  clock_period;
  logic         run_clock;
  logic         clock;
  logic         reset;

  // logic [7:0] data_0,data_1,data_2;

  // Interfaces

  yapp_if in0(clock, reset);

  clock_and_reset_if in1(clock,reset,run_clock,clock_period);

  channel_if in_ch0(clock,reset);
  channel_if in_ch1(clock,reset);
  channel_if in_ch2(clock,reset);

  hbus_if in_hbus(clock,reset);


  // CLKGEN module generates clock
  clkgen clkgen (
    .clock(clock),
    .run_clock(run_clock),
    .clock_period(clock_period)
  );

  yapp_router dut(
  .reset(reset),
  .clock(clock),
  .error(),

  // YAPP interface
  .in_data(in0.in_data),
  .in_data_vld(in0.in_data_vld),
  .in_suspend(in0.in_suspend),

  // Output Channels
  //Channel 0
  .data_0(in_ch0.data),
  .data_vld_0(in_ch0.data_vld),
  .suspend_0(in_ch0.suspend),
  //Channel 1
  .data_1(in_ch1.data),
  .data_vld_1(in_ch1.data_vld),
  .suspend_1(in_ch1.suspend),
  //Channel 2
  .data_2(in_ch2.data),
  .data_vld_2(in_ch2.data_vld),
  .suspend_2(in_ch2.suspend),

  // HBUS Interface 
  .haddr(in_hbus.haddr),
  .hdata(in_hbus.hdata_w),
  .hen(in_hbus.hen),
  .hwr_rd(in_hbus.hwr_rd));

  // initial begin
  //   reset <= 1'b0;
  //   //in0.in_suspend <= 1'b0;
  //   @(negedge clock)
  //     #1 reset <= 1'b1;
  //   @(negedge clock)
  //     #1 reset <= 1'b0;
  // end

endmodule
