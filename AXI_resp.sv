class AXI_resp extends uvm_component;
  `uvm_component_utils(AXI_resp)
  //uvm_analysis_imp #(AXI_tx,AXI_resp) aexport;

  function new(string name="AXI_resp",uvm_component parent);
    super.new(name,parent);
    //aexport=new("aexport",this);
  endfunction 
  virtual AXI_intf vif;
  byte mem[int];
  AXI_tx wra[15:0];
  AXI_tx rda[15:0];
  bit [ADDR_WIDTH-1:0] upper;
  bit [ADDR_WIDTH-1:0] lower;
  bit [ADDR_WIDTH-1:0] tx_size;
  bit [ADDR_WIDTH-1:0] upper_r;
  bit [ADDR_WIDTH-1:0] lower_r;




  bit [ADDR_WIDTH-1:0] write_addr_t;
  bit [BURST_LENGTH-1:0] write_len_t;
  bit [2:0] write_size_t;
  bit [1:0] write_type_t;

  bit [ADDR_WIDTH-1:0] read_addr_t;
  bit [BURST_LENGTH-1:0] read_len_t;
  bit [2:0] read_size_t;
  bit [1:0] read_type_t;


  function void build();
    if(!uvm_config_db#(virtual AXI_intf)::get(this,"","vif",vif))begin
      `uvm_error("RSP_BUILD_ERR","data retrival failed") 
    end
  endfunction

  task run();
    $display("vkuhbjbyhuvbvhjvighbihlvvhjvhlgigvhjvhjvbv.jbhlhvucvvi;giugiv");
    forever begin
      @(posedge vif.clk);
      if(vif.AWVALID==1)begin
        vif.AWREADY=1;
        //         wrA[vif.AWID].ADDR= vif.AWADDR;
        //         wrA[vif.AWID].BURST_LEN=vif.AWLEN;
        //         wrA[vif.AWID].BURST_SIZE=vif.AWSIZE;
        //         wrA[vif.AWID].BURST_TYPE=vif.AWBURST;
        write_addr_t= vif.AWADDR;
        write_len_t=vif.AWLEN;
        write_size_t=vif.AWSIZE;
        write_type_t=vif.AWBURST;
        @(posedge vif.clk);
        vif.AWREADY=0;
      end
      // WRITE DATA 
      for(int i=0;i<write_len_t;i++)begin
        if(vif.WVALID==1)begin
          vif.WREADY=1;

          if(write_type_t==INCR)begin
            mem[write_addr_t]=vif.WDATA[7:0];
            mem[write_addr_t+1]=vif.WDATA[15:8];
            mem[write_addr_t+2]=vif.WDATA[23:16];
            mem[write_addr_t+3]=vif.WDATA[31:24];
            write_addr_t+=4;
          end



          else if (write_type_t == WRAP) begin

            $display("wrap");
            tx_size = (write_len_t + 1) * (2 ** write_size_t);
            lower   = write_addr_t - (write_addr_t % tx_size);
            upper   = lower + tx_size ;
            $display("write_addr_t = %h", write_addr_t);
            $display("lower        = %h", lower);
            $display("upper        = %h", upper);
            // @(posedge vif.clk);

            if(write_addr_t< upper) begin
              mem[write_addr_t + 0] = vif.WDATA[7:0];
              mem[write_addr_t + 1] = vif.WDATA[15:8];
              mem[write_addr_t + 2] = vif.WDATA[23:16];
              mem[write_addr_t + 3] = vif.WDATA[31:24];
              write_addr_t += 2 * write_size_t;
            end
            else begin         
              if(write_addr_t == upper) begin

                write_addr_t = lower;
                $display("wrapped addr = %h", write_addr_t);
              end//upper if
            end// else
          end//else if
        end //for
 
        if(vif.WLAST==1)begin
          vif.BVALID=1;
        end
        @(posedge vif.clk);
        vif.WREADY=0;
        @(posedge vif.clk);
        vif.BVALID=0;
      end

      // READ  ADDRESS
      if(vif.ARVALID==1)begin
        vif.ARREADY=1;      
        read_addr_t= vif.ARADDR;
        read_len_t=vif.ARLEN;
        read_size_t=vif.ARSIZE;
        read_type_t=vif.ARBURST;

        //READ DATA 
        drive_read_data(vif.ARID);
        @(posedge vif.clk);
        vif.ARREADY=0;
      end
      else begin
        vif.ARREADY=0; 
      end
      #1;
    end
    for(int i=lower;i<=upper;i++)begin
    $display("mem[%h]=%h",write_addr_t,mem[write_addr_t]);
    end
  endtask
  


  task drive_read_data(bit[ID_WIDTH-1:0] ID);
    for(int i=0;i<=read_len_t;i++)begin
      @(posedge vif.clk);
      vif.RREADY=1;
      vif.RID=ID;
      if(read_type_t==INCR)begin
        vif.RDATA={
          mem[read_addr_t+3],
          mem[read_addr_t+2],
          mem[read_addr_t+1],
          mem[read_addr_t+0]
        };
        read_addr_t+=4;
      end
      else if (read_type_t == WRAP) begin
        $display("wrap");
        tx_size = (read_len_t + 1)*(2 ** read_size_t);
        lower_r = read_addr_t - (read_addr_t % tx_size);
        upper_r   = lower_r + tx_size - 1;
        $display("write_addr_t = %h", read_addr_t);
        $display("lower_r        = %h", lower_r);
        $display("upper_r        = %h", upper_r);
        // @(posedge vif.clk);

        if(read_addr_t< upper_r) begin
          vif.RDATA={
            mem[read_addr_t+3],
            mem[read_addr_t+2],
            mem[read_addr_t+1],
            mem[read_addr_t+0]
          };

          read_addr_t += 2 * read_size_t;
        end
        else begin         
          if(read_addr_t == upper_r) begin
            read_addr_t=lower_r;
          end
        end
      end
    
    vif.RRESP= 2'b00;
    vif.RLAST=(i==read_len_t)? 1:0;       
    wait(vif.RVALID==1);
    end
    //       @(posedge vif.clk);
    //       vif.RID=0;
    //       vif.RDATA=0;
    //       vif.RRESP=0;
    //       vif.RLAST=0;
    //       vif.RREA=0;
    
    
    
  endtask
endclass
// class AXI_resp extends uvm_component;
//   `uvm_component_utils(AXI_resp)
//   //uvm_analysis_imp #(AXI_tx,AXI_resp) aexport;
  
//   function new(string name="AXI_resp",uvm_component parent);
//   super.new(name,parent);
//     //aexport=new("aexport",this);
//  endfunction 
//   virtual AXI_intf vif;
//   byte mem[int];
//   AXI_tx wra[15:0];
//   AXI_tx rda[15:0];
  
  
  
  
//   bit [ADDR_WIDTH-1:0] write_addr_t;
//   bit [BURST_LENGTH-1:0] write_len_t;
//   bit [2:0] write_size_t;
//   bit [1:0] write_type_t;
  
//   bit [ADDR_WIDTH-1:0] read_addr_t;
//   bit [BURST_LENGTH-1:0] read_len_t;
//   bit [2:0] read_size_t;
//   bit [1:0] read_type_t;


//   function void build();
//     if(!uvm_config_db#(virtual AXI_intf)::get(this,"","vif",vif))begin
//       `uvm_error("RSP_BUILD_ERR","data retrival failed") 
//     end
//   endfunction

//   task run();
//     forever begin
//       @(posedge vif.clk);
//       if(vif.AWVALID==1)begin
//         vif.AWREADY=1;
// //         wrA[vif.AWID].ADDR= vif.AWADDR;
// //         wrA[vif.AWID].BURST_LEN=vif.AWLEN;
// //         wrA[vif.AWID].BURST_SIZE=vif.AWSIZE;
// //         wrA[vif.AWID].BURST_TYPE=vif.AWBURST;
//         write_addr_t= vif.AWADDR;
//         write_len_t=vif.AWLEN;
//         write_size_t=vif.AWSIZE;
//         write_type_t=vif.AWBURST;
//         @(posedge vif.clk);
//         vif.AWREADY=0;
//       end
//       // WRITE DATA 
//       if(vif.WVALID==1)begin
//         vif.WREADY=1;
//         #1;
//         mem[write_addr_t]=vif.WDATA[7:0];
//         mem[write_addr_t+1]=vif.WDATA[15:8];
//         mem[write_addr_t+2]=vif.WDATA[23:16];
//         mem[write_addr_t+3]=vif.WDATA[31:24];
//         write_addr_t+=4;
//         if(vif.WLAST==1)begin
//           vif.BVALID=1;
//         end
//         @(posedge vif.clk);
//         vif.WREADY=0;
//          @(posedge vif.clk);
// 		vif.BVALID=0;
        
//       end
      
//       // READ  ADDRESS
//       if(vif.ARVALID==1)begin
//         vif.ARREADY=1;      
//         read_addr_t= vif.ARADDR;
//         read_len_t=vif.ARLEN;
//         read_size_t=vif.ARSIZE;
//         read_type_t=vif.ARBURST;
       
//         //READ DATA 
//         drive_read_data(vif.ARID);
//         @(posedge vif.clk);
//         vif.ARREADY=0;
//       end
//       else begin
//         vif.ARREADY=0; 
//       end
//       #1;
//     end
//    endtask
      
  
//   task drive_read_data(bit[ID_WIDTH-1:0] ID);
//     for(int i=0;i<=read_len_t;i++)begin
//       @(posedge vif.clk);
//       vif.RREADY=1;
//       vif.RID=ID;
//       vif.RDATA={
//         mem[read_addr_t+3],
//         mem[read_addr_t+2],
//         mem[read_addr_t+1],
//         mem[read_addr_t+0]
//       };
//       read_addr_t+=4;
//       vif.RRESP= 2'b00;
//       vif.RLAST=(i==read_len_t)? 1:0;       
//       wait(vif.RVALID==1);
//     end
// //       @(posedge vif.clk);
// //       vif.RID=0;
// //       vif.RDATA=0;
// //       vif.RRESP=0;
// //       vif.RLAST=0;
// //       vif.RREA=0;
//   endtask
// endclass


