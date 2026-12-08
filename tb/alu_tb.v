`timescale 1ns/1ps
module alu_tb;
reg [31:0] A,B;
reg [3:0] alu_control;
wire zero;
wire [31:0] result;

alu dut(.A(A),.B(B),.alu_control(alu_control),.zero(zero),.result(result));

reg [31:0] expected_result;
reg expected_zero;
integer total_checks;
integer error_count;

task check_alu;
input [31:0] actual_result, expected_value;
input actual_zero , expected_flag;
input [5:0] case_number;
begin 
    total_checks = total_checks + 1;
    if (actual_result !== expected_value || actual_zero !== expected_flag) begin
        $display("[FAIL] TC%0d | Actual Result : %h | Expected result : %h | Actual Zero : %b | Expected Zero : %b", case_number , actual_result,expected_value,actual_zero,expected_flag);
        error_count = error_count + 1;
    end else $display("[PASS] TC%0d | Actual Result : %h | Expected Result : %h | Zero Flag : %b", case_number , actual_result,expected_value,actual_zero);
end
endtask

initial begin
    total_checks = 0;
    error_count = 0;
    $dumpfile("build/alu.vcd");
    $dumpvars(0,alu_tb);
    // ADD
    alu_control = 4'b0000;
    A = 32'h0000000A ; B = 32'h00000014 ; expected_result = 32'h0000001E ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd1);
    A = 32'h00000000 ; B = 32'h00000000 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd2);
    A = 32'hFFFFFFFF ; B = 32'h00000001 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd3);
    A = 32'h7FFFFFFF ; B = 32'h00000001 ; expected_result = 32'h80000000 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd4);
    // SUB
    alu_control = 4'b0001;
    A = 32'h00000014 ; B = 32'h0000000A ; expected_result = 32'h0000000A ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd5);
    A = 32'h0000000A ; B = 32'h0000000A ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd6);
    A = 32'h00000000 ; B = 32'h00000001 ; expected_result = 32'hFFFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd7);
    A = 32'h80000000 ; B = 32'h00000001 ; expected_result = 32'h7FFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd8);
    // AND
    alu_control = 4'b0010;
    A = 32'hFFFFFFFF ; B = 32'h0F0F0F0F ; expected_result = 32'h0F0F0F0F ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd9);
    A = 32'hAAAAAAAA ; B = 32'h55555555 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd10);
    A = 32'h12345678 ; B = 32'h00000000 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd11);
    // OR
    alu_control = 4'b0011;
    A = 32'hF0000000 ; B = 32'h0000000F ; expected_result = 32'hF000000F ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd12);
    A = 32'hAAAAAAAA ; B = 32'h55555555 ; expected_result = 32'hFFFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd13);
    A = 32'h00000000 ; B = 32'h00000000 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd14);
    // XOR
    alu_control = 4'b0100;
    A = 32'hAAAAAAAA ; B = 32'h55555555 ; expected_result = 32'hFFFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd15);
    A = 32'h12345678 ; B = 32'h12345678 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd16);
    A = 32'hFFFFFFFF ; B = 32'h00000000 ; expected_result = 32'hFFFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd17);
    // SLL
    alu_control = 4'b0101;
    A = 32'h00000001 ; B = 32'h00000004 ; expected_result = 32'h00000010 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd18);
    A = 32'h00000001 ; B = 32'h0000001F ; expected_result = 32'h80000000 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd19);
    A = 32'hFFFFFFFF ; B = 32'h00000020 ; expected_result = 32'hFFFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd20);
    // SRL
    alu_control = 4'b0110;
    A = 32'h80000000 ; B = 32'h00000001 ; expected_result = 32'h40000000 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd21);
    A = 32'hFFFFFFFF ; B = 32'h00000004 ; expected_result = 32'h0FFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd22);
    A = 32'h00000001 ; B = 32'h00000001 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd23);
    // SRA
    alu_control = 4'b0111;
    A = 32'h80000000 ; B = 32'h00000001 ; expected_result = 32'hC0000000 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd24);
    A = 32'h80000000 ; B = 32'h00000004 ; expected_result = 32'hF8000000 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd25);
    A = 32'h7FFFFFFF ; B = 32'h00000004 ; expected_result = 32'h07FFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd26);
    // SLT
    alu_control = 4'b1000;
    A = 32'hFFFFFFFF ; B = 32'h00000001 ; expected_result = 32'h00000001 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd27);
    A = 32'h00000001 ; B = 32'hFFFFFFFF ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd28);
    A = 32'h80000000 ; B = 32'h7FFFFFFF ; expected_result = 32'h00000001 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd29);
    A = 32'h00000005 ; B = 32'h00000005 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd30);
    // SLTU
    alu_control = 4'b1001;
    A = 32'hFFFFFFFF ; B = 32'h00000001 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd31);
    A = 32'h00000001 ; B = 32'hFFFFFFFF ; expected_result = 32'h00000001 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd32);
    A = 32'h00000000 ; B = 32'hFFFFFFFF ; expected_result = 32'h00000001 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd33);
    A = 32'h00000005 ; B = 32'h00000005 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd34);
    // INVALID CONTROLS
    alu_control = 4'b1010;
    A = 32'h12345678 ; B = 32'h87654321 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd35);

    alu_control = 4'b1011;
    A = 32'hFFFFFFFF ; B = 32'hFFFFFFFF ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd36);

    alu_control = 4'b1100;
    A = 32'hAAAAAAAA ; B = 32'h55555555 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd37);

    alu_control = 4'b1101;
    A = 32'h00000001 ; B = 32'h00000001 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd38);

    alu_control = 4'b1110;
    A = 32'h80000000 ; B = 32'h00000001 ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd39);

    alu_control = 4'b1111;
    A = 32'h7FFFFFFF ; B = 32'hFFFFFFFF ; expected_result = 32'h00000000 ; expected_zero = 1; #1; check_alu(result,expected_result,zero,expected_zero,6'd40);
    // ADDITIONAL ZERO FLAG AND SHIFT BOUNDARY TESTS
    alu_control = 4'b0000;
    A = 32'hFFFFFFFF ; B = 32'h00000000 ; expected_result = 32'hFFFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd41);

    alu_control = 4'b0111;
    A = 32'hFFFFFFFF ; B = 32'h0000001F ; expected_result = 32'hFFFFFFFF ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd42);

    alu_control = 4'b0110;
    A = 32'h80000000 ; B = 32'h00000020 ; expected_result = 32'h80000000 ; expected_zero = 0; #1; check_alu(result,expected_result,zero,expected_zero,6'd43);


    #1; $display("====================================================================");
    $display("\t\t\tArithmetic logic Unit\t\t\t");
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