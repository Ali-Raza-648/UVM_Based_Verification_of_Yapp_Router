// 64 bit option for AWS labs
-64

-uvmhome /home/cc/mnt/XCELIUM2309/tools/methodology/UVM/CDNS-1.1d

+UVM_TESTNAME=introspect_test
+UVM_VERBOSITY=UVM_HIGH
+SVSEED=random

-timescale 1ns/1ns

//-gui 
//-access 
//rwc

// include directories
//*** add incdir include directories here

-incdir ../../yapp/sv
-incdir ../../channel/sv
-incdir ../../clock_and_reset/sv
-incdir ../../hbus/sv

-incdir ../sv

// compile files
//*** add compile files here

../../yapp/sv/yapp_pkg.sv
../../yapp/sv/yapp_if.sv

../../channel/sv/channel_pkg.sv
../../channel/sv/channel_if.sv

../../clock_and_reset/sv/clock_and_reset_pkg.sv
../../clock_and_reset/sv/clock_and_reset_if.sv

../../hbus/sv/hbus_pkg.sv
../../hbus/sv/hbus_if.sv

../sv/router_module.sv

../../router_rtl/yapp_router.sv 
cdns_uvmreg_utils_pkg.sv
yapp_router_regs_rdb.sv
clkgen.sv
hw_top.sv
tb_top.sv