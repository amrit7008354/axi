class AXI_env extends uvm_env;
	
  `uvm_component_utils(AXI_env)
  
  function new(string name="AXI_env",uvm_component parent);
super.new(name,parent);
endfunction
  
  AXI_magent 	magent;
  AXI_sagent 	sagent;
  AXI_sbd        sbd;
   
  function void build();
    super.build();
    magent=AXI_magent	::type_id::create("magent",this);
    sagent=AXI_sagent	::type_id::create("sagent",this);
    sbd  =AXI_sbd   	::type_id::create("sbd",this);
 endfunction
  
   function void connect();
     magent.mon1.port.connect(sbd.sbd_imp);
//      sagent.mon2.port.connect(sbd.sbd_imp);
  endfunction
  endclass 
 
  
