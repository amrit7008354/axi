class AXI_sbd extends uvm_scoreboard;
    `uvm_component_utils(AXI_sbd)
  byte mem[int];
  bit[DATA_WIDTH-1:0] temp_data;
  bit[DATA_WIDTH-1:0] actual_data;
  bit[DATA_WIDTH-1:0] expected_data;
  

  function new(string name="AXI_sbd",uvm_component parent);
super.new(name,parent);
endfunction
  
  uvm_analysis_imp#(AXI_tx,AXI_sbd) sbd_imp;
  AXI_tx tx,txQ[$];
  
  function void build();
    super.build();
       sbd_imp=new("sbd_imp",this);
  endfunction
  
  task run();
    forever begin
      wait(txQ.size()>0);
      tx=txQ.pop_front();
      
      if(tx.wr_rd)begin

        for(int i=0;i<=tx.BURST_LEN;i++)begin
          temp_data=tx.WDATA.pop_front();
          mem[tx.ADDR]=temp_data[7:0];
          mem[tx.ADDR+1]=temp_data[15:8];
          mem[tx.ADDR+2]=temp_data[23:16];
          mem[tx.ADDR+3]=temp_data[31:24];
          tx.ADDR=tx.ADDR+2**tx.BURST_SIZE;
         // $display(" #############################\n mem=%p\n######################",mem);

        end
      end
      else begin       
        for(int i=0;i<=tx.BURST_LEN;i++)begin
          expected_data[7:0]= mem[tx.ADDR+0] ;
          expected_data[15:8]= mem[tx.ADDR+1];
          expected_data[23:16]=mem[tx.ADDR+2];
          expected_data[31:24]=mem[tx.ADDR+3];
          actual_data=tx.RDATA.pop_front();
          $display("actual_data=%0h expected_data=%0h",actual_data,expected_data);
          if(expected_data==actual_data) common::match++;
          else common::mismatch++;
          
          tx.ADDR=tx.ADDR+2**tx.BURST_SIZE;
        end        
      end
    end
  endtask

  virtual function void write(AXI_tx tx);
//     $display("wr_rd=%d data=%p",tx.wr_rd,tx.DATA);
    txQ.push_back(tx);
    $display(" #############################sbd ######################");
   tx.print();
  endfunction
endclass