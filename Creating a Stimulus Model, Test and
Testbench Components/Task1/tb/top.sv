module top;
// import the UVM library
// include the UVM macros
 import uvm_pkg::*;
`include "uvm_macros.svh"
// import the YAPP package
import yapp_pkg::*;
// generate 5 random packets and use the print method
// to display the results

// experiment with the copy, clone and compare UVM method

initial begin
    yapp_packet p1,p2,p3;

    $display("Generate 5 Random Packets");  
    
    repeat(5) begin 
        p1 = new("p1");
        p1.randomize();
        p1.print();
    end
    $display("\nExperiment with UVM Print Method:");
    $display("\nTREE Printer");
    p1.print(uvm_default_tree_printer);
    $display("\nLINE Printer");
    p1.print(uvm_default_line_printer);

    $display("\nExperiment with UVM Copy method:");
    p2 = new("p2");
    p2.copy(p1);
    p2.print();

    $display("\nExperiment with UVM Clone");
    $cast(p3, p1.clone());
    p3.print();

    $display("\nExperiment with UVM Compare");
    $display("Compare 2 Matching packets");
    p2.compare(p1);
    $display("\nCompare 2 Not-Matching packets");
    p1.randomize();
    p2.compare(p1);
        
    $display("\nTESTING COMPLETE");

    #10;
    $stop;
end

endmodule : top
