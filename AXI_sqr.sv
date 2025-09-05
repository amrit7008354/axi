class AXI_sqr extends uvm_sequencer#(AXI_tx);
	
  `uvm_component_utils(AXI_sqr)



  function new(string name="AXI_sqr",uvm_component parent);
    super.new(name,parent);
endfunction
  
  function void build();
    super.build();
  endfunction
  
endclass
