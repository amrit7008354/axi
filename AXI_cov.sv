
class AXI_cov extends uvm_subscriber#(AXI_tx);
  `uvm_component_utils(AXI_cov)
  
  AXI_tx tx;
  
  
//   covergroup cg;
//     WR_RD_CP:coverpoint tx.wr_rd
//     {
//       bins write= {1'b1};
//       bins read= {1'b0};
//     }
//     ADDR_CP:coverpoint tx.ADDR
//     {
//       option.auto_bin_max=16;
//     }
//     BURST_LEN_CP:coverpoint tx.BURST_LEN
//     {
//       option.auto_bin_max=8;
//     }
//     BURST_SIZE_CP:coverpoint tx.BURST_SIZE
//     {
//       option.auto_bin_max=8;
//     }
//     BURST_TYPE_CP:coverpoint tx.BURST_TYPE
//     {
//       ignore_bins size1= {2'b00};
//              bins size2= {2'b01};
//       ignore_bins size3= {2'b10};
//       ignore_bins size4= {2'b11};
//     }
//     ID_CP:coverpoint tx.ID
//     {
//       option.auto_bin_max=16;
//     }
//     RESP_CP:coverpoint tx.BRESP
//     {
//              bins resp1= {2'b00};
//       ignore_bins resp2= {2'b01};
//       ignore_bins resp3= {2'b10};
//       ignore_bins resp4= {2'b11};
//     }
//     WR_RD_ADDR_CROSS: cross WR_RD_CP,ADDR_CP;
//     WR_RD_LEN_CROSS: cross WR_RD_CP,BURST_LEN_CP;
//     WR_RD_SIZE_CROSS: cross WR_RD_CP,BURST_SIZE_CP;
//     WR_RD_TYPE_CROSS: cross WR_RD_CP,BURST_TYPE_CP;
//   endgroup
  
 
  covergroup cg;
    coverpoint tx.wr_rd{
      ignore_bins wr = {1};
      bins rd = {0};
    }
   coverpoint tx.ADDR;
   coverpoint tx.ID;
   coverpoint tx.BURST_LEN;
   coverpoint tx.BURST_SIZE;
   coverpoint tx.BURST_TYPE;
   coverpoint tx.BRESP;
    
   cross tx.wr_rd, tx.BURST_TYPE;
   cross tx.BURST_SIZE, tx.BURST_LEN;
  endgroup



    
  function new(string name="AXI_cov",uvm_component parent);
    super.new(name,parent);
    cg=new();
  endfunction
  
  
  virtual function void write(AXI_tx t);
    $cast(tx,t);
    cg.sample();
    $display("Coverage percentage:: %0.2f",cg.get_coverage());
  endfunction
endclass 
  