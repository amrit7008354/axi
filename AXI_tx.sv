class AXI_tx extends uvm_sequence_item;
  
  //WRITE ADDRESS
  rand bit wr_rd;
  rand bit[ID_WIDTH-1:0] ID;
  rand bit[ADDR_WIDTH-1:0] ADDR;
  rand bit[BURST_LENGTH-1:0] BURST_LEN;
  rand bit[2:0] BURST_SIZE;
  rand burst_type_t BURST_TYPE;
  rand bit [1:0] BRESP;

  rand bit[DATA_WIDTH-1:0] WDATA[$];//WRITE DATA
   
  bit[DATA_WIDTH-1:0] RDATA[$];//READ DATA 
  
  `uvm_object_utils_begin(AXI_tx)
  `uvm_field_int(wr_rd,UVM_ALL_ON)
  `uvm_field_int(ID,UVM_ALL_ON)
  `uvm_field_int(ADDR,UVM_ALL_ON)
  `uvm_field_int(BURST_LEN,UVM_ALL_ON)
  `uvm_field_int(BURST_SIZE,UVM_ALL_ON)
  `uvm_field_enum(burst_type_t,BURST_TYPE,UVM_ALL_ON)
  `uvm_field_queue_int(WDATA,UVM_ALL_ON)
  `uvm_field_queue_int(RDATA,UVM_ALL_ON)
  `uvm_object_utils_end
 function new(string name="");
    super.new(name);
endfunction

  
   constraint data_c
  {
    WDATA.size()== BURST_LEN+1;
  }
  constraint burst_type_ac
  {
    soft BURST_TYPE== INCR;
  }
  constraint burst_type_rr
  {
    BURST_TYPE!=RSVD_BURST_TYPE;
  }
  constraint burst_wrap_rr
  {
    (BURST_TYPE==WRAP)->(BURST_LEN inside {1,3,9,17});
  }
  
endclass 
  

