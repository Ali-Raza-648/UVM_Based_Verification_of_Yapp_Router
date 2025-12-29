class base_test extends uvm_test;

    `uvm_component_utils(base_test)

    router_tb tb;

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

   virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info("MSG", "build phase of test (uvm_test) is being executed", UVM_HIGH)
        //uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_5_packets::get_type());
        //uvm_config_int::set( this, "*", "recording_detail", 1);
        tb = router_tb::type_id::create("tb", this);
    endfunction

    function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_topology();
    endfunction

   task run_phase(uvm_phase phase);
      uvm_objection obj = phase.get_objection();
      obj.set_drain_time(this, 200ns);
   endtask

    function void check_phase(uvm_phase phase);
        check_config_usage();
    endfunction

endclass

// class test2 extends base_test;
//     `uvm_component_utils(test2)
//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction
// endclass

// class short_packet_test extends base_test;

//     `uvm_component_utils(short_packet_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_5_packets::get_type());
//     endfunction

// endclass

// class set_config_test extends base_test;

//     `uvm_component_utils(set_config_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         //tb.uvc_env.agent.is_active = UVM_PASSIVE;
//         uvm_config_int::set(this, "tb.uvc_env.agent", "is_active", UVM_PASSIVE);
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_5_packets::get_type());        
//     endfunction

// endclass

// class incr_payload_test extends base_test;

// `uvm_component_utils(incr_payload_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_incr_payload_seq::get_type());
//     endfunction

// endclass

// class exhaustive_seq_test extends base_test;

// `uvm_component_utils(exhaustive_seq_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_exhaustive_seq::get_type());
//     endfunction

// endclass

// class yapp_012_test extends base_test;

// `uvm_component_utils(yapp_012_test)

//     function new(string name, uvm_component parent);
//         super.new(name,parent);
//     endfunction

//    virtual function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
//         uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_012_seq::get_type());
//     endfunctionimport yapp_router_reg_pkg::*;

// endclass

class simple_test extends base_test;

`uvm_component_utils(simple_test)

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
        uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_012_seq::get_type());
        uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
        uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
    endfunction

endclass

class test_uvc_integration extends base_test;

`uvm_component_utils(test_uvc_integration)

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        //set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
        uvm_config_wrapper::set(this, "tb.uvc_env.agent.sequencer.run_phase","default_sequence",yapp_exhaustive_seq::get_type());
        uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
        uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
        uvm_config_wrapper::set(this, "tb.hbus.masters[0].sequencer.run_phase","default_sequence", hbus_small_packet_seq::get_type());
    endfunction

endclass

class m_ch_test extends base_test;

`uvm_component_utils(m_ch_test)

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        set_type_override_by_type(yapp_packet::get_type(),short_yapp_packet::get_type());
        uvm_config_wrapper::set(this,"tb.mcseqr.run_phase","default_sequence",router_simple_mcseq::get_type());
        uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
        uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());

    endfunction

endclass

class  uvm_reset_test extends base_test;

    uvm_reg_hw_reset_seq reset_seq;

  // component macro
  `uvm_component_utils(uvm_reset_test)

  // component constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
      uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
      uvm_reg::include_coverage("*", UVM_NO_COVERAGE);
      reset_seq = uvm_reg_hw_reset_seq::type_id::create("uvm_reset_seq");
      super.build_phase(phase);
  endfunction

  virtual task run_phase (uvm_phase phase);
     phase.raise_objection(this, "Raising Objection to run uvm built in reset test");
     // Set the model property of the sequence to our Register Model instance
     // Update the RHS of this assignment to match your instance names. Syntax is:
     //  <testbench instance>.<register model instance>
     reset_seq.model = tb.yapp_rm;
     // Execute the sequence (sequencer is already set in the testbench)
     reset_seq.start(null);
     phase.drop_objection(this," Dropping Objection to uvm built reset test finished");
     
     
  endtask

endclass

class uvm_mem_walk_test extends base_test;

    uvm_mem_walk_seq mem_walk_seq;

  // component macro
  `uvm_component_utils(uvm_mem_walk_test)

  // component constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
      uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
      uvm_reg::include_coverage("*", UVM_NO_COVERAGE);
      mem_walk_seq = uvm_mem_walk_seq::type_id::create("mem_walk_seq");
      super.build_phase(phase);
  endfunction

  virtual task run_phase (uvm_phase phase);
     phase.raise_objection(this, {"Raising Objection ",get_type_name()});
     // Set the model property of the sequence to our Register Model instance
     // Update the RHS of this assignment to match your instance names. Syntax is:
     //  <testbench instance>.<register model instance>
     mem_walk_seq.model = tb.yapp_rm;
     // Execute the sequence (sequencer is already set in the testbench)
     mem_walk_seq.start(null);
     phase.drop_objection(this,{"Raising Objection ",get_type_name()});
     
  endtask

endclass

class  reg_access_test extends base_test;

  // component macro
  `uvm_component_utils(reg_access_test)

  yapp_regs_c yapp_regs;
  
  // component constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
      uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());;
      uvm_reg::include_coverage("*", UVM_NO_COVERAGE);
      super.build_phase(phase);
  endfunction

  function void connect_phase(uvm_phase phase);
    yapp_regs = tb.yapp_rm.router_yapp_regs;
  endfunction

  virtual task run_phase (uvm_phase phase);
     logic [7:0] rdata, wrdata;
     uvm_status_e status;
     phase.raise_objection(this, {"Raising Objection ",get_type_name()});
     
    // read/write access check - en_reg
    // Front-door write a unique value.
    // Peek and check the DUT value matches.
    // Poke a new value.
    // Front-door read this new value.
    
    `uvm_info("ACCESS_TEST", "RW test FDwr/peek/poke/FDrd en_reg", UVM_NONE)
    wrdata = 8'hA5;
    yapp_regs.en_reg.write(status, wrdata,UVM_FRONTDOOR);
    `uvm_info("API_TEST", $sformatf("WROTE FD en_reg:0x%0h", wrdata), UVM_NONE)
    yapp_regs.en_reg.peek(status, rdata);
    `uvm_info("API_TEST", $sformatf("PEEK en_reg:0x%0h",rdata), UVM_NONE)
    yapp_regs.en_reg.poke(status, ~wrdata);
    `uvm_info("API_TEST", $sformatf("POKE en_reg:0x%0h", ~wrdata), UVM_NONE)
    yapp_regs.en_reg.read(status, rdata, UVM_FRONTDOOR);
    `uvm_info("API_TEST", $sformatf("READ FD en_reg:0x%0h",rdata), UVM_NONE)

    `uvm_info("ACCESS_TEST", "RO test poke/FDrd/FDwr/peek addr0_cnt_reg", UVM_NONE)
    yapp_regs.addr0_cnt_reg.poke(status, wrdata);
    `uvm_info("API_TEST", $sformatf("POKE addr0_cnt_reg:0x%0h", wrdata), UVM_NONE)
    yapp_regs.addr0_cnt_reg.read(status, rdata, UVM_FRONTDOOR);
    `uvm_info("API_TEST", $sformatf("READ FD addr0_cnt_reg:0x%0h", rdata), UVM_NONE)
    yapp_regs.addr0_cnt_reg.write(status, ~wrdata, UVM_FRONTDOOR);
    `uvm_info("API_TEST", $sformatf("WROTE FD addr0_cnt_reg:0x%0h", ~wrdata), UVM_NONE)  
    yapp_regs.addr0_cnt_reg.peek(status, rdata);
    `uvm_info("API_TEST", $sformatf("PEEK addr0_cnt_reg:0x%0h", rdata), UVM_NONE)

     phase.drop_objection(this,{"Dropping Objection ",get_type_name()});
     
  endtask

endclass

class reg_function_test extends base_test;

  // component macro
  `uvm_component_utils(reg_function_test)

  yapp_regs_c yapp_regs;
  yapp_tx_sequencer yapp_seqr;
  
  yapp_012_seq yapp012;

  // component constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
      uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
      uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
      uvm_reg::include_coverage("*", UVM_NO_COVERAGE);
      yapp012 = yapp_012_seq::type_id::create("yapp012", this); 
      super.build_phase(phase);
  endfunction

  function void connect_phase(uvm_phase phase);
    yapp_regs = tb.yapp_rm.router_yapp_regs;
    yapp_seqr = tb.uvc_env.agent.sequencer;
  endfunction

  virtual task run_phase (uvm_phase phase);
     logic [7:0] rdata;
     uvm_status_e status;
     phase.raise_objection(this, {"Raising Objection ",get_type_name()});
     // enable automatic checking on read
     tb.yapp_rm.default_map.set_check_on_read(0);
     
     // Set router enable bit only (default)
    yapp_regs.en_reg.write(status, 8'h01);
    `uvm_info("REG_SEQ", "Wrote 8'h01 to en_reg", UVM_NONE )
    // Read en_reg
    yapp_regs.en_reg.read(status, rdata);
    assert (rdata == 8'h01)
      `uvm_info("REG_SEQ", $sformatf("Read %h from en_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from en_reg - expected 8'h01", rdata))

    // send 3 consecutive packets to addresses 0,1,2,
    yapp012.start(yapp_seqr);

    // Read addr0 packet counter
    yapp_regs.addr0_cnt_reg.read(status, rdata);
    assert (rdata == 8'h00)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr0_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr0_cnt_reg - expected 8'h00", rdata))
    // Read addr1 packet counter
    yapp_regs.addr1_cnt_reg.read(status, rdata);
    assert (rdata == 8'h00)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr1_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr1_cnt_reg - expected 8'h00", rdata))
    // Read addr2 packet counter
    yapp_regs.addr2_cnt_reg.read(status, rdata);
    assert (rdata == 8'h00)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr2_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr2_cnt_reg - expected 8'h00", rdata))
    // Read illegal (addr3) packet counter
    yapp_regs.addr3_cnt_reg.read(status, rdata);
    assert (rdata == 8'h00)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr3_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr3_cnt_reg - expected 8'h00", rdata))

     // enable router and all counters - 'hff ignoring reserved bit
    yapp_regs.en_reg.write(status, 8'hff);
    `uvm_info("REG_SEQ", "Wrote 8'hff to en_reg", UVM_NONE )
     
    // send 6 consecutive packets to addresses 0,1,2, cycling the address
    yapp012.start(yapp_seqr);
    yapp012.start(yapp_seqr);

    // Read addr0 packet counter
    //#1;
    yapp_regs.addr0_cnt_reg.read(status, rdata);
    assert (rdata == 8'h02)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr0_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr0_cnt_reg - expected 8'h02", rdata))
    // Read addr1 packet counter
    yapp_regs.addr1_cnt_reg.read(status, rdata);
    assert (rdata == 8'h02)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr1_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr1_cnt_reg - expected 8'h02", rdata))
    // Read addr2 packet counter
    yapp_regs.addr2_cnt_reg.read(status, rdata);
    assert (rdata == 8'h02)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr2_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr2_cnt_reg - expected 8'h02", rdata))
    // Read illegal (addr3) packet counter
    yapp_regs.addr3_cnt_reg.read(status, rdata);
    assert (rdata == 8'h00)
      `uvm_info("REG_SEQ", $sformatf("Read %h from addr3_cnt_reg", rdata), UVM_NONE )
    else
      `uvm_error("REG_SEQ_ERROR", $sformatf("Read %h from addr3_cnt_reg - expected 8'h00", rdata))

    // Read parity error counter 
    yapp_regs.parity_err_cnt_reg.read(status, rdata);
    `uvm_info("REG_SEQ_PARITY_ERROR", $sformatf("Read %h from parity_err_cnt_reg", rdata), UVM_NONE )
    // Read oversized (dropped) packet counter 
    yapp_regs.oversized_pkt_cnt_reg.read(status, rdata);
    `uvm_info("REG_SEQ_OVERSIZED", $sformatf("Read %h from oversized_pkt_cnt_reg", rdata), UVM_NONE )
    yapp_regs.mem_size_reg.read(status, rdata);
    `uvm_info("REG_SEQ_FROM_MEM_SIZE", $sformatf("Read %h from mem_size_reg", rdata), UVM_NONE )

     phase.drop_objection(this,{"Dropping Objection ",get_type_name()});
     
  endtask

endclass


class check_on_read_test extends base_test;

  // component macro
  `uvm_component_utils(check_on_read_test)

  yapp_regs_c yapp_regs;
  yapp_tx_sequencer yapp_seqr;
  
  yapp_012_seq yapp012;

  // component constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
      uvm_config_wrapper::set(this, "tb.ch?.rx_agent.sequencer.run_phase","default_sequence", channel_rx_resp_seq::get_type());
      uvm_config_wrapper::set(this, "tb.clk_rst.agent.sequencer.run_phase","default_sequence", clk10_rst5_seq::get_type());
      uvm_reg::include_coverage("*", UVM_NO_COVERAGE);
      yapp012 = yapp_012_seq::type_id::create("yapp012", this); 
      super.build_phase(phase);
  endfunction

  function void connect_phase(uvm_phase phase);
    yapp_regs = tb.yapp_rm.router_yapp_regs;
    yapp_seqr = tb.uvc_env.agent.sequencer;
  endfunction

  virtual task run_phase (uvm_phase phase);
     logic [7:0] rdata;
     uvm_status_e status;
     phase.raise_objection(this, {"Raising Objection ",get_type_name()});
     // enable automatic checking on read
     tb.yapp_rm.default_map.set_check_on_read(0);
     
     // Set router enable bit only (default)
    yapp_regs.en_reg.write(status, 8'h01);
    `uvm_info("REG_SEQ", "Wrote 8'h01 to en_reg", UVM_NONE )
    // Read en_reg
    yapp_regs.en_reg.read(status, rdata);
    // checking now automatic

    // send 3 consecutive packets to addresses 0,1,2,
    yapp012.start(yapp_seqr);

    // Read addr0 packet counter
    yapp_regs.addr0_cnt_reg.mirror(status, UVM_CHECK);
    // Read addr1 packet counter
    yapp_regs.addr1_cnt_reg.mirror(status, UVM_CHECK);
    // Read addr2 packet counter
    yapp_regs.addr2_cnt_reg.mirror(status, UVM_CHECK);
    // Read illegal (addr3) packet counter
    yapp_regs.addr3_cnt_reg.mirror(status, UVM_CHECK);

     // enable router and all counters - 'hff ignoring reserved bit
    yapp_regs.en_reg.write(status, 8'hff);
    `uvm_info("REG_SEQ", "Wrote 8'hff to en_reg", UVM_NONE )
     
    // send 6 consecutive packets to addresses 0,1,2, cycling the address
    yapp012.start(yapp_seqr);
    yapp012.start(yapp_seqr);

    // Read addr0 packet counter
    yapp_regs.addr0_cnt_reg.predict(2);
    yapp_regs.addr0_cnt_reg.mirror(status, UVM_CHECK);
    // Read addr1 packet counter
    yapp_regs.addr1_cnt_reg.predict(2);
    yapp_regs.addr1_cnt_reg.mirror(status, UVM_CHECK);
    // Read addr2 packet counter
    yapp_regs.addr2_cnt_reg.predict(2);
    yapp_regs.addr2_cnt_reg.mirror(status, UVM_CHECK);
    // Read illegal (addr3) packet counter
    yapp_regs.addr3_cnt_reg.predict(0);
    yapp_regs.addr3_cnt_reg.mirror(status, UVM_CHECK);

    // Read parity error counter 
    yapp_regs.parity_err_cnt_reg.read(status, rdata);
    `uvm_info("REG_SEQ", $sformatf("Read %h from parity_err_cnt_reg", rdata), UVM_NONE )
    // Read oversized (dropped) packet counter 
    yapp_regs.oversized_pkt_cnt_reg.read(status, rdata);
    `uvm_info("REG_SEQ", $sformatf("Read %h from oversized_pkt_cnt_reg", rdata), UVM_NONE )
    yapp_regs.mem_size_reg.read(status, rdata);
    `uvm_info("REG_SEQ", $sformatf("Read %h from mem_size_reg", rdata), UVM_NONE )

     phase.drop_objection(this,{"Dropping Objection ",get_type_name()});
     
  endtask

endclass 


class introspect_test extends base_test;

  // component macro
  `uvm_component_utils(introspect_test)

  yapp_regs_c yapp_regs;
  
  // component constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction 

  function void build_phase(uvm_phase phase);
      uvm_reg::include_coverage("*", UVM_NO_COVERAGE);
      super.build_phase(phase);
  endfunction

  function void connect_phase(uvm_phase phase);
    yapp_regs = tb.yapp_rm.router_yapp_regs;
  endfunction

  virtual task run_phase (uvm_phase phase);
     logic [7:0] rdata, wrdata, ok;
     uvm_status_e status;
     uvm_reg qreg[$], rwregs[$], roregs[$];
     phase.raise_objection(this, {"Raising Objection ",get_type_name()});
     
     yapp_regs.get_registers(qreg);
     foreach (qreg[i])
       `uvm_info("ALLREG",$sformatf("%s",qreg[i].get_name()),UVM_NONE)
     
     foreach (qreg[i])
       if (qreg[i].get_rights() == "RO")
         roregs.push_back(qreg[i]);
     foreach (roregs[i])
       `uvm_info("ROREG",$sformatf("%s",roregs[i].get_name()),UVM_NONE)

     rwregs = qreg.find(i) with (i.get_rights() == "RW");
     foreach (rwregs[i])
       `uvm_info("RWREG",$sformatf("%s",rwregs[i].get_name()),UVM_NONE)


     phase.drop_objection(this,{"Dropping Objection ",get_type_name()});
     
  endtask

endclass
