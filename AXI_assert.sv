// module AXI_assert(clk,rst);
//   parameter WIDTH=16;
//   parameter DEPTH=16;
//   parameter ADDR_WIDTH=$clog2(DEPTH);
  
//   input wire clk_i;
//   input wire rst_i;
//   input wire valid_i;
//   input wire wr_rd_i;
//   input wire [ADDR_WIDTH-1:0] addr_i;
//   input wire [WIDTH-1:0] wdata_i;
  
//   input reg ready_o;
//   input reg [WIDTH-1:0] rdata_o;
  
//   always@(posedge clk_i or posedge rst_i)begin
//      $display("address=%0h wdata=%0h rdata=%0h",addr_i,wdata_i,rdata_o);
//   end
//   property handshake;
//     disable iff(rst_i==1)
//     @(posedge clk_i) (valid_i) |-> ##[0:5] ready_o==1;
//   endproperty
//   HANDSHAKE: assert property(handshake)
//     $display("assertion failed for handshake");
    
//   property wr_rd;
//     disable iff(rst_i==1)
//     @(posedge clk_i) valid_i==1 && ready_o==1 |-> wr_rd_i==1 || wr_rd_i==0;
//   endproperty
//   WR_RD: assert property(wr_rd)
//     $display("assertion failed for wr_rd");
      
//   property addr;
//     disable iff(rst_i==1)
//     @(posedge clk_i) wr_rd_i==1 |-> !($isunknown(addr_i));
//   endproperty
//   ADDR:assert property(addr)
//     $display("assertion failed for addr");
        
//   property wdata;
//     disable iff(rst_i==1)
//     @(posedge clk_i) wr_rd_i==1 |-> !($isunknown(wdata_i));
//   endproperty
//     WDATA:assert property(wdata)
//     $display("assertion failed for wdata");
      
//   property rdata;
//     disable iff(rst_i==1)
//     @(posedge clk_i) wr_rd_i==0 |-> !($isunknown(rdata_o));
//   endproperty
//     RDATA:assert property(rdata)
//       $display("assertion failed for rdata");
// endmodule