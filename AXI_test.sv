
class AXI_test extends uvm_test;

  `uvm_component_utils(AXI_test)
  AXI_env env;
  function new (string name= "AXI_test",uvm_component parent);
    super.new(name,parent);
  endfunction 
  function void build();
    env=AXI_env::type_id::create("env",this);
  endfunction

  function void end_of_elaboration();
    uvm_top.print_topology();
  endfunction
endclass

 

///////////////////////////////////////////////////


class AXI_wr_rd_test extends AXI_test;
  `uvm_component_utils(AXI_wr_rd_test)
  function new (string name= "AXI_test",uvm_component parent);
    super.new(name,parent);
  endfunction 
  task run_phase(uvm_phase phase);
    seq_wr_rd seq;
    seq=seq_wr_rd::type_id::create("seq",this);
    
    phase.raise_objection(this);
    seq.start(env.magent.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
  
  function void report();
    if(common::match!=0 && common::mismatch==0) $display("******* TEST PASSED ******** matches:%0d  mismatches:%0d",common::match,common::mismatch);
    else $display("******* TEST FAILED ******** matches:%0d  mismatches:%0d",common::match,common::mismatch);
  endfunction
  
endclass






