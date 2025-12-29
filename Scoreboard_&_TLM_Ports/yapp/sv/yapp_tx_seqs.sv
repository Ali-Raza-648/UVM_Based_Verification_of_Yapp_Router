class yapp_base_seq extends uvm_sequence #(yapp_packet);
  
  // Required macro for sequences automation
  `uvm_object_utils(yapp_base_seq)

  // Constructor
  function new(string name="yapp_base_seq");
    super.new(name);
  endfunction

  task pre_body();
    uvm_phase phase;
    `ifdef UVM_VERSION_1_2
      // in UVM1.2, get starting phase from method
      phase = get_starting_phase();
    `else
      phase = starting_phase;
    `endif
    if (phase != null) begin
      phase.raise_objection(this, get_type_name());
      `uvm_info(get_type_name(), "raise objection", UVM_MEDIUM)
    end
  endtask : pre_body

  task post_body();
    uvm_phase phase;
    `ifdef UVM_VERSION_1_2
      // in UVM1.2, get starting phase from method
      phase = get_starting_phase();
    `else
      phase = starting_phase;
    `endif
    if (phase != null) begin
      phase.drop_objection(this, get_type_name());
      `uvm_info(get_type_name(), "drop objection", UVM_MEDIUM)
    end
  endtask : post_body

endclass : yapp_base_seq

//------------------------------------------------------------------------------
//
// SEQUENCE: yapp_5_packets
//
//  Configuration setting for this sequence
//    - update <path> to be hierarchial path to sequencer 
//
//  uvm_config_wrapper::set(this, "<path>.run_phase",
//                                 "default_sequence",
//                                 yapp_5_packets::get_type());
//
//------------------------------------------------------------------------------
class yapp_5_packets extends yapp_base_seq;
  
  // Required macro for sequences automation
  `uvm_object_utils(yapp_5_packets)

  // Constructor
  function new(string name="yapp_5_packets");
    super.new(name);
  endfunction

  // Sequence body definition
  virtual task body();
    `uvm_info(get_type_name(), "Executing yapp_5_packets sequence", UVM_LOW)
     repeat(5)
      `uvm_do(req)
  endtask
  
endclass : yapp_5_packets

class yapp_1_seq extends yapp_base_seq;

`uvm_object_utils(yapp_1_seq)

function new(string name = "yapp_1_seq");
  super.new(name);
endfunction

virtual task body();

  `uvm_info(get_type_name(),"In yapp_1_seq",UVM_LOW)
  `uvm_do_with(req,{addr == 1;})
  
endtask

endclass

class yapp_012_seq extends yapp_base_seq;

`uvm_object_utils(yapp_012_seq)

function new(string name = "yapp_012_seq");
  super.new(name);
endfunction

virtual task body();
  
  `uvm_info(get_type_name(),"In yapp_012_seq",UVM_LOW)
  `uvm_do_with(req,{addr == 0; })
  `uvm_do_with(req,{addr == 1; })
  `uvm_do_with(req,{addr == 2; })

endtask

endclass

class yapp_111_seq extends yapp_base_seq;

`uvm_object_utils(yapp_111_seq)

yapp_1_seq seq_1;

function new(string name = "yapp_111_seq");
  super.new(name);
endfunction

virtual task body();
  
  `uvm_info(get_type_name(),"In yapp_111_seq",UVM_LOW)
   repeat(3) begin 
    `uvm_do(seq_1)
   end
  
endtask

endclass

class yapp_repeat_addr_seq extends yapp_base_seq;

`uvm_object_utils(yapp_repeat_addr_seq)

  // Sequence property with constraint
  rand bit [1:0] s_addr;
  constraint valid_address { s_addr != 3; }

  function new(string name = "yapp_repeat_addr_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(),"In yapp_repeat_addr_seq",UVM_LOW)

     repeat(2) begin 
    `uvm_do_with(req,{addr == s_addr;}) //lets try this too
     end

  endtask

endclass

class yapp_incr_payload_seq extends yapp_base_seq;

`uvm_object_utils(yapp_incr_payload_seq)

  function new(string name = "yapp_incr_payload_seq");
    super.new(name);
  endfunction

  virtual task body();

  `uvm_info(get_type_name(),"In yapp_incr_payload_seq",UVM_LOW)

  `uvm_create(req)
  //repeat (3)
  req.randomize();

  foreach (req.payload[i]) begin
    req.payload[i] = i;
  end

  req.calc_parity();

  `uvm_send(req)

  endtask

endclass

class yapp_rnd_seq extends yapp_base_seq;

`uvm_object_utils(yapp_rnd_seq)

  // Sequence property with constraint
  rand int countin;

  constraint countin_cons {countin inside {[1:10]};}

  function new(string name = "yapp_rnd_seq");
    super.new(name);
  endfunction

  virtual task body();

    `uvm_info(get_type_name(),"In yapp_rnd_seq",UVM_LOW)

    `uvm_info(get_type_name(),$sformatf("value of countin = %0d ",countin),UVM_LOW)

     repeat(countin) begin
    //#1;
    `uvm_do(req)
     end

  endtask

endclass

class six_yapp_seq extends yapp_base_seq;

`uvm_object_utils(six_yapp_seq)

yapp_rnd_seq seq_rnd;

function new(string name = "six_yapp_seq");
  super.new(name);
endfunction

virtual task body();
  
  `uvm_info(get_type_name(),"In six_yapp_seq",UVM_LOW)

  `uvm_do_with(seq_rnd,{countin == 6 ;})
  
endtask

endclass

class yapp_exhaustive_seq extends yapp_base_seq;

`uvm_object_utils(yapp_exhaustive_seq)

 yapp_1_seq single_seq;
 yapp_012_seq incr_addr_seq;
 yapp_111_seq nested_seq;
 yapp_repeat_addr_seq same_addr_seq;
 yapp_incr_payload_seq incr_payload_seq;
 yapp_rnd_seq rand_pkt_1_10;
 six_yapp_seq six_pkt;

  function new(string name = "yapp_exhaustive_seq");
     super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(),"In yapp_exhaustive_seq",UVM_LOW)
    `uvm_do(single_seq)
    `uvm_do(incr_addr_seq)
    `uvm_do(nested_seq)
    `uvm_do(same_addr_seq)
    `uvm_do(incr_payload_seq)
    `uvm_do(rand_pkt_1_10)
    `uvm_do(six_pkt)
  endtask

endclass

class uvcs_tx_seq extends yapp_base_seq;
  `uvm_object_utils(uvcs_tx_seq)

  function new(string name = "uvcs_tx_seq");
    super.new(name);
  endfunction

  virtual task body();
  `uvm_create(req)
  req.packet_delay = 1;
  // 0 - 3 = 4
  for (int i=0; i<4; i++) begin
      req.addr = i;

      for (int j=0; j<22; j++) begin

        req.length = j;
        req.payload=new[j];

        for (int k=0; k<j; k++) begin
          req.payload[k] = k;
        end
        
        randcase
          20: req.parity_type = BAD_PARITY;
          80: req.parity_type = GOOD_PARITY;
        endcase
        req.calc_parity();
        `uvm_send(req)

      end

    end
    
  endtask

  
endclass