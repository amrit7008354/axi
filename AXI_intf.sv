interface AXI_intf(input clk,rst);
  //WRITE ADDRESS
  bit wr_rd;
  bit[ID_WIDTH-1:0] AWID;
  bit[ADDR_WIDTH-1:0] AWADDR;
  bit[BURST_LENGTH-1:0] AWLEN;
  bit[2:0] AWSIZE;
  burst_type_t AWBURST;
//   bit AWLOCK;
  //   bit [3:0]AWCACHE;
  //   bit [2:0]AWPROT;
  bit AWVALID;
  bit AWREADY;
  
  //WRITE DATA
  bit[ID_WIDTH-1:0] WID;
  bit[DATA_WIDTH-1:0] WDATA;
  bit WLAST;
  bit[STRB_WIDTH-1:0] WSTRB; //STRB_WIDTH=DATA_WIDTH/8
  bit WVALID;
  bit WREADY;
  
  //WRITE RESPONSE
  bit[ID_WIDTH-1:0] BID;
  bit BRESP;
  bit BVALID;
  bit BREADY;

//////////////////////////////////////////////////////////////  
 
  //READ ADDRESS
  bit[ID_WIDTH-1:0] ARID;
  bit[ADDR_WIDTH-1:0] ARADDR;
  bit[BURST_LENGTH-1:0] ARLEN;
  bit[2:0] ARSIZE;
 burst_type_t ARBURST;
//   bit ARLOCK;
  //   bit [3:0]ARCACHE;
  //   bit [2:0]ARPROT;
  bit ARVALID;
  bit ARREADY;
  
  //READ DATA
  bit[ID_WIDTH-1:0] RID;
  bit[DATA_WIDTH-1:0] RDATA;
  bit RVALID;
  bit RREADY;
  bit RRESP;
  bit RLAST;

  
  
  /////////MASTER DRIVER CLOCKING BLOCK////////////
//   clocking mdr_cb(posedge clk);
//     default input #0 output #1;
//     output AWID;
//     output AWADDR;
//     output AWLEN;
//     output AWSIZE;
//     output AWBURST;
//     output AWVALID;   
//     output WID;
//     output WDATA;
//     output WLAST;
//     output WSTRB; 
//     output WVALID; 
//     output BREADY;
//     output ARID;
//     output ARADDR;
//     output ARLEN;
//     output ARSIZE;
//     output ARBURST;
//     output ARVALID;
//     input AWREADY;
//     input WREADY;
//     input BID;
//     input BRESP;
//     input BVALID;
//     input ARREADY;
//     input RID;
//     input RDATA;
//     input RVALID;
//     input RREADY;
//     input RRESP;
//   endclocking
  
//   /////////MASTER MONITOR CLOCKING BLOCK////////////
//   clocking sdr_cb(posedge clk);
//     default input #1;
//     input AWID;
//     input AWADDR;
//     input AWLEN;
//     input AWSIZE;
//     input AWBURST;
//     input AWVALID;   
//     input WID;
//     input WDATA;
//     input WLAST;
//     input WSTRB; 
//     input WVALID; 
//     input BREADY;
//     input ARID;
//     input ARADDR;
//     input ARLEN;
//     input ARSIZE;
//     input ARBURST;
//     input ARVALID;
//     input AWREADY;
//     input WREADY;
//     input BID;
//     input BRESP;
//     input BVALID;
//     input ARREADY;
//     input RID;
//     input RDATA;
//     input RVALID;
//     input RREADY;
//     input RRESP;
//   endclocking
  
//   ///////// RESPONDER CLOCKING BLOCK////////////
//   clocking mdr_cb(posedge clk);
//     default input #0 output #1;
//     input AWID;
//     input AWADDR;
//     input AWLEN;
//     input AWSIZE;
//     input AWBURST;
//     input AWVALID;   
//     input WID;
//     input WDATA;
//     input WLAST;
//     input WSTRB; 
//     input WVALID; 
//     input BREADY;
//     input ARID;
//     input ARADDR;
//     input ARLEN;
//     input ARSIZE;
//     input ARBURST;
//     input ARVALID;
//     output AWREADY;
//     output WREADY;
//     output BID;
//     output BRESP;
//     output BVALID;
//     output ARREADY;
//     output RID;
//     output RDATA;
//     output RVALID;
//     output RREADY;
//     output RRESP;
//   endclocking
  
 
endinterface
