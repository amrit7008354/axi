class AXI_seq extends uvm_sequence#(AXI_tx);
`uvm_object_utils(AXI_seq)
//obj
  function new(string name="AXI_seq");
    super.new(name);
endfunction

task body();
  `uvm_do(req)
endtask

  task post_body();
endtask
endclass 

  class seq_wr_rd extends AXI_seq;
  `uvm_object_utils(seq_wr_rd)
    function new(string name="AXI_seq");
    super.new(name);
endfunction
	
  AXI_tx txQ[$],tx;
  
  task body();
    repeat(common::count)begin
      `uvm_do_with(req,{req.wr_rd==1; 
                        req.BURST_TYPE==WRAP;
                       });
      tx=new req; 
      txQ.push_back(req);
    end
    repeat(common::count)begin
      tx=txQ.pop_front();
      `uvm_do_with(req,{req.wr_rd==0;
                        req.ID==tx.ID;
                        req.ADDR==tx.ADDR;
                        req.BURST_LEN==tx.BURST_LEN;
                        req.BURST_TYPE==tx.BURST_TYPE;
                   req.BURST_SIZE==tx.BURST_SIZE;});
    end
  endtask
endclass
class out_of_order extends AXI_seq;
  `uvm_component_utils(out_of_order)
  
  

  
  
 


