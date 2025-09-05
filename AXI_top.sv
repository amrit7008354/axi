module top;
  reg clk,rst;
  AXI_intf pif(clk,rst);

  always #5 clk=~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars();
  end

  initial begin
    clk=0;
    rst=1;
    //     reset();
    repeat(2)@(posedge clk);
    rst=0;
  end

//   task reset();
//     pif.AWVALID=0;
//     pif.AWREADY;
//     pif.WID;
//     pif.WDATA;
//     pif.WLAST;
//     pif.WSTRB; 
//     pif.WVALID;
//     pif.WREADY;
//     pif.BID;
//     pif.BRESP;
//     pif.BVALID;
//     pif.BREADY;
//     pif.ARID;
//     pif.ARADDR;
//     pif.ARLEN;
//     pif.ARSIZE;
//     pif.ARBURST;
//     pif.ARVALID;
//     pif.ARREADY;
//     pif.RID;
//     pif.RDATA;
//     pif.RVALID;
//     pif.RREADY;
//     pif.RRESP;
//   endtask

  initial begin
    uvm_config_db#(virtual AXI_intf)::set(uvm_root::get(),"*","vif",pif);
  end

  initial begin
    run_test("AXI_wr_rd_test");
  end
endmodule
