`timescale 1ns/1ps
module program_counter #(
    parameter DATA_WIDTH = 32 , 
    parameter [DATA_WIDTH-1:0] RESET_ADDR = {DATA_WIDTH{1'b0}}) // reset address = 0x00...
 (
    input clk,rst,pc_en,
    input [DATA_WIDTH-1:0] next_pc,
    output reg [DATA_WIDTH-1:0] pc
);

always @(posedge clk) begin
  if(rst) pc <= RESET_ADDR;
  else begin
    if(pc_en) pc <= next_pc; // if !pc_en it gives the previous input 
  end
end

endmodule
