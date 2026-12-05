module register_file #(parameter DATA_WIDTH = 32 , parameter ADDR_WIDTH = 5) (
    input clk,rst,reg_write,
    input [ADDR_WIDTH-1:0] rs1_addr , rs2_addr , rd_addr,
    input [DATA_WIDTH-1:0] rd_data,
    output [DATA_WIDTH-1:0] rs1_data , rs2_data
);
localparam REG_COUNT = 2**ADDR_WIDTH ; // no of registers is 2 power address width

reg [DATA_WIDTH-1:0] reg_file_array [0:REG_COUNT-1];

integer i;

always @(posedge clk) begin
  if(rst!=0) begin
    for (i=0;i<REG_COUNT;i=i+1) begin 
        reg_file_array[i] <= 0;
    end
  end else if (reg_write!=0 && rd_addr!=0) begin
    reg_file_array[rd_addr] <= rd_data ; 
  end
end // no else as it is a sequential storage array therefore it retains its previous value

assign rs1_data = (rs1_addr != 0) ? reg_file_array[rs1_addr] : 0;
assign rs2_data = (rs2_addr != 0) ? reg_file_array[rs2_addr] : 0;

endmodule

