// 64 bit option for AWS labs
-64

-uvmhome /home/cc/mnt/XCELIUM2309/tools/methodology/UVM/CDNS-1.1d

+UVM_TESTNAME=yapp_012_test
+UVM_VERBOSITY=UVM_HIGH
+SVSEED=random

-timescale 1ns/1ns

-gui 
-access 
rwc

// include directories
//*** add incdir include directories here
-incdir ../sv
// compile files
//*** add compile files here
../sv/yapp_pkg.sv
../sv/yapp_if.sv
../../router_rtl/yapp_router.sv 
clkgen.sv
hw_top.sv
tb_top.sv