// 64 bit option for AWS labs
-64

-uvmhome /home/cc/mnt/XCELIUM2309/tools/methodology/UVM/CDNS-1.1d

+UVM_TESTNAME=short_packet_test
+UVM_VERBOSITY=UVM_HIGH
+SVSEED=random

// include directories
//*** add incdir include directories here
-incdir ../sv
// compile files
//*** add compile files here
../sv/yapp_pkg.sv
top.sv