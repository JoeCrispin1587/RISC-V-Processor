`timescale 1ns/1ps
module alu_decoder_tb;
reg [1:0] alu_op;
reg [2:0] funct3;
reg [6:0] funct7;
wire [3:0] alu_control;

alu_decoder dut (.alu_op(alu_op),.funct3(funct3),.funct7(funct7),.alu_control(alu_control));

reg [3:0] expected_alu_control;
integer total_checks;
integer error_count;

task check_alu_control;
input [4:0] case_number;
input [3:0] actual_alu_control;
input [3:0] expected_value;
begin 
    total_checks = total_checks + 1;
    if (actual_alu_control !== expected_value ) begin
        $display("[FAIL] TC%0d | Actual ALU_CONTROL : %b | Expected ALU_CONTROL : %b", case_number , actual_alu_control,expected_value);
        error_count = error_count + 1;
    end else $display("[PASS] TC%0d | Actual ALU_CONTROL : %b | Expected ALU_CONTROL : %b", case_number , actual_alu_control,expected_value);
end
endtask

initial begin
    total_checks = 0;
    error_count = 0;
    $dumpfile("build/alu_decoder.vcd");
    $dumpvars(0,alu_decoder_tb);
    // Load and Store 
    alu_op = 2'b00;
    funct3 = 3'b010; funct7 = 7'b0000000; expected_alu_control = 4'b0000; #1 ; check_alu_control(5'd2,alu_control,expected_alu_control);
    funct3 = 3'b000; funct7 = 7'b0000000; expected_alu_control = 4'b0000; #1 ; check_alu_control(5'd1,alu_control,expected_alu_control);
    funct3 = 3'b010; funct7 = 7'b0000000; expected_alu_control = 4'b0000; #1 ; check_alu_control(5'd3,alu_control,expected_alu_control);
    funct3 = 3'b111; funct7 = 7'b0100000; expected_alu_control = 4'b0000; #1 ; check_alu_control(5'd4,alu_control,expected_alu_control);
    // Branch
    alu_op = 2'b01;
    funct3 = 3'b000; funct7 = 7'b0000000; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd5,alu_control,expected_alu_control);
    funct3 = 3'b001; funct7 = 7'b0000000; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd6,alu_control,expected_alu_control);
    funct3 = 3'b100; funct7 = 7'b0000000; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd7,alu_control,expected_alu_control);
    funct3 = 3'b101; funct7 = 7'b0000000; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd8,alu_control,expected_alu_control);
    funct3 = 3'b110; funct7 = 7'b0000000; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd9,alu_control,expected_alu_control);
    funct3 = 3'b111; funct7 = 7'b0000000; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd10,alu_control,expected_alu_control);
    // R-Type 
    alu_op = 2'b10;
    funct3 = 3'b000; funct7 = 7'b0000000; expected_alu_control = 4'b0000; #1 ; check_alu_control(5'd11,alu_control,expected_alu_control);
    funct3 = 3'b000; funct7 = 7'b0100000; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd12,alu_control,expected_alu_control);
    funct3 = 3'b001; funct7 = 7'b0000000; expected_alu_control = 4'b0101; #1 ; check_alu_control(5'd13,alu_control,expected_alu_control);
    funct3 = 3'b010; funct7 = 7'b0000000; expected_alu_control = 4'b1000; #1 ; check_alu_control(5'd14,alu_control,expected_alu_control);
    funct3 = 3'b011; funct7 = 7'b0000000; expected_alu_control = 4'b1001; #1 ; check_alu_control(5'd15,alu_control,expected_alu_control);
    funct3 = 3'b100; funct7 = 7'b0000000; expected_alu_control = 4'b0100; #1 ; check_alu_control(5'd16,alu_control,expected_alu_control);
    funct3 = 3'b101; funct7 = 7'b0000000; expected_alu_control = 4'b0110; #1 ; check_alu_control(5'd17,alu_control,expected_alu_control);
    funct3 = 3'b101; funct7 = 7'b0100000; expected_alu_control = 4'b0111; #1 ; check_alu_control(5'd18,alu_control,expected_alu_control);
    funct3 = 3'b110; funct7 = 7'b0000000; expected_alu_control = 4'b0011; #1 ; check_alu_control(5'd19,alu_control,expected_alu_control);
    funct3 = 3'b111; funct7 = 7'b0000000; expected_alu_control = 4'b0010; #1 ; check_alu_control(5'd20,alu_control,expected_alu_control);
    // funct7 
    alu_op = 2'b10;
    funct3 = 3'b000; funct7 = 7'b0000001; expected_alu_control = 4'b0000; #1 ; check_alu_control(5'd21,alu_control,expected_alu_control);
    funct3 = 3'b000; funct7 = 7'b0100001; expected_alu_control = 4'b0001; #1 ; check_alu_control(5'd22,alu_control,expected_alu_control);
    funct3 = 3'b101; funct7 = 7'b0000001; expected_alu_control = 4'b0110; #1 ; check_alu_control(5'd23,alu_control,expected_alu_control);
    funct3 = 3'b101; funct7 = 7'b0100001; expected_alu_control = 4'b0111; #1 ; check_alu_control(5'd24,alu_control,expected_alu_control);
    // Default
    alu_op = 2'b11;
    funct3 = 3'b000; funct7 = 7'b0000001; expected_alu_control = 4'b0000; #1 ; check_alu_control(5'd25,alu_control,expected_alu_control);

    #1; $display("====================================================================");
    $display("\t\t\tArithmetic Decoder\t\t\t");
    $display("====================================================================");
    $display("Total Checks : %d", total_checks);
    $display("Passed : %d", total_checks-error_count);
    $display("Failed : %d", error_count);
    if(!error_count) $display("FINAL RESULT : PASS");
    else $display("FINAL RESULT : FAIL");
    $display("====================================================================");
    $finish;

end 
endmodule