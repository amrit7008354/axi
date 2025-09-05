class AXI_magent extends uvm_agent;
`uvm_component_utils(AXI_magent)

  function new (string name= "AXI_magent",uvm_component parent);
    super.new(name,parent);
endfunction 
AXI_sqr sqr;
AXI_drv drv;
AXI_mon  mon1;
AXI_cov  cov;


 function void build();
    super.build();
    sqr=AXI_sqr::type_id::create("sqr",this);
    drv=AXI_drv::type_id::create("drv",this);
	mon1=AXI_mon::type_id::create("mon1",this);
	cov=AXI_cov::type_id::create("cov",this);
  endfunction
  
  function void connect();
    drv.seq_item_port.connect(sqr.seq_item_export);
    mon1.port.connect(cov.analysis_export);
  endfunction
  endclass 
