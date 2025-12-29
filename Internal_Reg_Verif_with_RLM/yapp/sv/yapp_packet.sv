`include "uvm_macros.svh"
import uvm_pkg::*;
// Define your enumerated type(s) here
typedef enum bit {GOOD_PARITY, BAD_PARITY } parity_type_e;
class yapp_packet extends uvm_sequence_item;

// Follow the lab instructions to create the packet.
// Place the packet declarations in the following order:

  // Define protocol data

  // Define control knobs

  // Enable automation of the packet's fields

  // Define packet constraints

  // Add methods for parity calculation and class construction

  rand logic [1:0] addr;
  rand logic [5:0] length;
  rand logic [7:0] payload [];
  bit [7:0] parity;

  rand parity_type_e parity_type;
  rand int packet_delay;

  `uvm_object_utils_begin (yapp_packet)
    `uvm_field_int(addr,UVM_ALL_ON)
    `uvm_field_int(length,UVM_ALL_ON) 
    `uvm_field_array_int(payload,UVM_ALL_ON) 
    `uvm_field_int(parity,UVM_ALL_ON)
    `uvm_field_enum(parity_type_e,parity_type,UVM_ALL_ON)
    `uvm_field_int(packet_delay,UVM_ALL_ON)  
  `uvm_object_utils_end

  constraint addr_cons { addr inside {[0:2]};}
  constraint length_cons { length inside {[0:63]};}
  constraint payload_cons { payload.size() == length ;}
  constraint parity_weighted_cons { parity_type dist {GOOD_PARITY := 25 , BAD_PARITY := 1};}
  constraint packet_delay_cons { packet_delay inside {[1:20]};}

  function new (string name = "yapp_packet");
    super.new(name);
  endfunction

  // function bit [7:0] calc_parity ();
  //   parity = {length,addr};
  //   for (int i=0; i < payload.size(); i++) begin
  //     parity = parity ^ payload[i] ;
  //   end
  //  return parity;  
  // endfunction

  // function void set_parity();
  //   parity = calc_parity();
  //   if (parity_type == BAD_PARITY) begin
  //     parity = ~ parity;
  //   end
  // endfunction

  // function void post_randomize();
  //   set_parity();
  // endfunction

   // This method calculates the parity over the header and payload
  function bit [7:0] calc_parity();
    calc_parity = {length, addr};
    //foreach(payload[i])
    for (int i=0; i<length; i++)
      calc_parity = calc_parity ^ payload[i];
  endfunction 

  // post_randomize() - calculates parity
  function void post_randomize();
    if (parity_type == GOOD_PARITY)
         parity = calc_parity();
    else do
      parity = $urandom;
    while( parity == calc_parity());
  endfunction

endclass: yapp_packet

class short_yapp_packet extends yapp_packet;

  `uvm_object_utils_begin (short_yapp_packet)
    `uvm_field_int(addr,UVM_ALL_ON)
    `uvm_field_int(length,UVM_ALL_ON) 
    `uvm_field_array_int(payload,UVM_ALL_ON) 
    `uvm_field_int(parity,UVM_ALL_ON)
    `uvm_field_enum(parity_type_e,parity_type,UVM_ALL_ON)
    `uvm_field_int(packet_delay,UVM_ALL_ON)  
  `uvm_object_utils_end

  function new(string name = "short_yapp_packet");
    super.new(name);
  endfunction

  constraint sh_length_cons {length < 15 ;}
  //constraint sh_addr_cons { addr != 2;}

endclass
