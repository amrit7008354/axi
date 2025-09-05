class AXI_sagent extends uvm_agent;
  `uvm_component_utils(AXI_sagent)
AXI_resp resp;
AXI_mon  mon2;


  function new (string name="AXI_sagent",uvm_component parent);
  super.new(name,parent);
endfunction 


 function void build();
    super.build();
   resp=AXI_resp::type_id::create("resp",this);
//    mon2=AXI_mon::type_id::create("mon2",this);
  endfunction
endclass
  
  
//   function void connect();
//     resp.aexport.connect(.analysis_imp );
//   endfunction
//   endclass 

  