class AXI_drv extends uvm_driver#(AXI_tx);
	`uvm_component_utils(AXI_drv)
	function new(string name="AXI_env",uvm_component parent);
super.new(name,parent);
endfunction
    AXI_tx tx;
    virtual AXI_intf vif;
    
    function void build();	
      if(!uvm_config_db#(virtual AXI_intf)::get(this,"","vif",vif))begin
        `uvm_error("DRV_BUILD_ERR","data retrival failed") 
      end
    endfunction
    
    task run_phase(uvm_phase phase);
      wait(vif.rst==0);
      forever begin
        seq_item_port.get_next_item(req);
        drive(req);
        seq_item_port.item_done();
      end
    endtask
    
  task drive(AXI_tx tx);
      if(tx.wr_rd)begin
        write_addr_phase(tx);
        write_data_phase(tx);
        write_resp_phase(tx);
      end
      else begin
        read_addr_phase(tx);
        read_data_phase(tx);
      end
    endtask
    
  task write_addr_phase(AXI_tx tx);
      @(posedge vif.clk);
      vif.AWID=tx.ID;
      vif.AWADDR=tx.ADDR;
      vif.AWLEN=tx.BURST_LEN;
      vif.AWSIZE=tx.BURST_SIZE;
      vif.AWBURST=tx.BURST_TYPE;
      vif.AWVALID=1;
      
      wait(vif.AWREADY==1);
      @(posedge vif.clk);
      vif.AWID=0;
      vif.AWADDR=0;
      vif.AWLEN=0;
      vif.AWSIZE=0;
//       vif.AWBURST=2'b00;
      vif.AWVALID=0;
    endtask
  
  
  
 task write_data_phase(AXI_tx tx);
      for(int i=0;i<=tx.BURST_LEN;i++)begin
        @(posedge vif.clk);
        vif.WID=tx.ID;
        vif.WDATA=tx.WDATA.pop_front();
        vif.WSTRB=4'b1111;
        vif.WLAST=(i==tx.BURST_LEN)? 1:0;
        vif.WVALID=1;
        wait(vif.WREADY==1);
        @(posedge vif.clk);
        vif.WID=0;
        vif.WDATA=0;
        vif.WSTRB=0;
        vif.WLAST=0;
        vif.WVALID=0;
  end
endtask

        
  task write_resp_phase(AXI_tx tx);
//         vif.BID=tx.ID;
    while(vif.BVALID==0)begin
          @(posedge vif.clk);
        end
        vif.BREADY=1;
  
        @(posedge vif.clk);
//         vif.WID=0;
        vif.BREADY=0;
    endtask
  
  task read_addr_phase(AXI_tx tx);
    @(posedge vif.clk);
    vif.ARVALID=1;
    vif.ARID=tx.ID;
    vif.ARADDR=tx.ADDR;
    vif.ARLEN=tx.BURST_LEN;
    vif.ARSIZE=tx.BURST_SIZE;
    vif.ARBURST=tx.BURST_TYPE;
    $display("%d",vif.ARSIZE);
    $display("%d",tx.BURST_SIZE);
    wait(vif.ARREADY==1);
    @(posedge vif.clk);
    vif.ARID=0;
    vif.ARADDR=0;
    vif.ARLEN=0;
    vif.ARSIZE=0;
//     vif.ARBURST=0;
    vif.ARVALID=0;
  endtask
  
  task read_data_phase(AXI_tx tx);
    for(int i=0;i<=tx.BURST_LEN;i++)begin
      @(posedge vif.clk);
      vif.RVALID=1;     
      wait(vif.RREADY==1);
    end
      @(posedge vif.clk);
      vif.RVALID=0;
  endtask
endclass

 