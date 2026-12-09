module main_decoder(
    input [6:0] opcode,
    output reg_write,mem_write,alu_src,branch,jump,
    output [1:0] result_src,alu_op,
    output [2:0] imm_src
);

reg [11:0] controls;

always @(*) begin
  case (opcode)
    7'b0110011: controls = 12'b1_0_0_00_000_10_0_0; // R-Type
    7'b0010011: controls = 12'b1_0_1_00_000_11_0_0; // I-Type
    7'b0000011: controls = 12'b1_0_1_01_000_00_0_0; // Load
    7'b0100011: controls = 12'b0_1_1_00_001_00_0_0; // Store
    7'b1100011: controls = 12'b0_0_0_00_010_01_1_0; // Branch
    7'b1101111: controls = 12'b1_0_0_10_100_00_0_1; // JAL
    default: controls = 12'b0_0_0_00_000_00_0_0;
  endcase
end
assign {reg_write,mem_write,alu_src,result_src,imm_src,alu_op,branch,jump} = controls;
endmodule