module alu(
    input [31:0] A,B,
    input [3:0] alu_control,
    output zero,
    output reg [31:0] result
);

always @(*) begin
    case(alu_control) 
    4'b0000: result = A + B; // ADD
    4'b0001: result = A - B; // SUB
    4'b0010: result = A & B; // AND (BITWISE)
    4'b0011: result = A | B; // OR (BITWISE)
    4'b0100: result = A ^ B; // XOR (BITWISE)
    4'b0101: result = A << B[4:0]; //SLL
    4'b0110: result = A >> B[4:0]; // SRL (LOGICAL)
    4'b0111: result = $signed(A) >>> B[4:0]; // SRA (ARITHMETIC)
    4'b1000: result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0; // SLT (SIGNED)
    4'b1001: result = (A < B) ? 32'd1 : 32'd0; // SLTU (UNSIGNED)
    default : result = 32'd0;
endcase
end

assign zero = (result == 0) ? 1:0; // ZERO (FLAG)
endmodule