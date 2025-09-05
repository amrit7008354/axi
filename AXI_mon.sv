class AXI_mon extends uvm_monitor;

  `uvm_component_utils(AXI_mon)
  uvm_analysis_port #(AXI_tx) port;

  virtual AXI_intf vif;
//   uvm_analysis_port #(AXI_tx) port;

  function new(string name = "AXI_mon", uvm_component parent = null);
    super.new(name, parent);
    port = new("port",this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual AXI_intf)::get(this, "", "vif", vif))
      `uvm_error("AXIMON", "vif not set via config DB")
  endfunction

  task run_phase(uvm_phase phase);
    AXI_tx tx;
    forever begin
      @(posedge vif.clk);
     #1;

      // WRITE ADDRESS CHANNEL
      if (vif.AWVALID && vif.AWREADY) begin
        tx = AXI_tx::type_id::create("tx", this);
        $display(" MON &&&&&&&&&&&&&&&&&%0d",get_full_name());
        tx.ID         = vif.AWID;
        tx.ADDR       = vif.AWADDR;
        tx.BURST_LEN  = vif.AWLEN;
        tx.BURST_SIZE = vif.AWSIZE;
        tx.BURST_TYPE = vif.AWBURST;

        `uvm_info("AXI_MON", $sformatf("Captured WRITE ADDR: ID=%0h ADDR=%0h LEN=%0d", tx.ID, tx.ADDR, tx.BURST_LEN), UVM_LOW)
      end

      // WRITE DATA CHANNEL
      if (vif.WVALID && vif.WREADY) begin
       // tx = AXI_tx::type_id::create("tx", this); 
      
        tx.WDATA.push_back(vif.WDATA);
        `uvm_info("AXI_MON", $sformatf("Captured WRITE DATA: DATA=%h", vif.WDATA), UVM_LOW)
      end

      // WRITE RESPONSE
      if (vif.BVALID && vif.BREADY) begin
        tx.BRESP = vif.BRESP;
        tx.wr_rd=1;
                    //$display(" #############################sbd ######################");
       // tx.print();
        port.write(tx);
        `uvm_info("AXI_MON", "Captured WRITE RESPONSE", UVM_LOW)
      end
// READ ADDRESS CHANNEL
      if (vif.ARVALID && vif.ARREADY) begin
        tx = AXI_tx::type_id::create("tx", this);
        tx.ID         = vif.ARID;
        tx.ADDR       = vif.ARADDR;
        tx.BURST_LEN  = vif.ARLEN;
        tx.BURST_SIZE = vif.ARSIZE;
        tx.BURST_TYPE = vif.ARBURST;

        `uvm_info("AXI_MON", $sformatf("Captured READ ADDR: ID=%0h ADDR=%0h LEN=%0d", tx.ID, tx.ADDR, tx.BURST_LEN), UVM_LOW)
      end
      // READ DATA CHANNEL
      if (vif.RVALID && vif.RREADY) begin
       // tx = AXI_tx::type_id::create("tx", this); 
        tx.RDATA.push_back(vif.RDATA);
        `uvm_info("AXI_MON", $sformatf("Captured READ DATA: DATA=%h LAST=%b", vif.RDATA, vif.RLAST), UVM_LOW)
        if (vif.RLAST) port.write(tx);
      end
    end
  endtask
endclass

