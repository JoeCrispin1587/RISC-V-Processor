`timescale 1ns/1ps
module pc_plus4_tb ;
reg [31:0] pc;
wire [31:0] pc_plus_4;

pc_plus4 dut (.pc(pc),.pc_plus_4(pc_plus_4));

reg [31:0] expected_pc_plus_4;

integer total_checks;
integer error_count;

task check_pc_4;
input [31:0] actual_pc_4;
input [31:0] expected_value;
input [3:0] case_number;
begin 
    total_checks = total_checks + 1;
    if (actual_pc_4 !== expected_value ) begin
        $display("[FAIL] TC%0d | INPUT PC : %h | Actual value : %h | Expected value : %h", case_number , pc, actual_pc_4,expected_value);
        error_count = error_count + 1;
    end else $display("[PASS] TC%0d | Actual value : %h | Expected value : %h", case_number , actual_pc_4,expected_value);
end
endtask

initial begin 
    total_checks = 0;
    error_count = 0;
    $dumpfile("build/pc_plus4.vcd");
    $dumpvars(0,pc_plus4_tb);
    pc = 32'h00000000 ; expected_pc_plus_4 = 32'h00000004 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd1);
    pc = 32'h00000004 ; expected_pc_plus_4 = 32'h00000008 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd2); 
    pc = 32'h00000008 ; expected_pc_plus_4 = 32'h0000000C ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd3);
    pc = 32'h0000000C ; expected_pc_plus_4 = 32'h00000010 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd4);
    pc = 32'h000000FC ; expected_pc_plus_4 = 32'h00000100 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd5);
    pc = 32'h0000FFFC ; expected_pc_plus_4 = 32'h00010000 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd6);
    pc = 32'h000003FC ; expected_pc_plus_4 = 32'h00000400 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd7);
    pc = 32'h80000000 ; expected_pc_plus_4 = 32'h80000004 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd8);
    pc = 32'hFFFFFFFC ; expected_pc_plus_4 = 32'h00000000 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd9);
    pc = 32'h00000003 ; expected_pc_plus_4 = 32'h00000007 ; #10; check_pc_4 (pc_plus_4,expected_pc_plus_4,4'd10);
    #10; $display("====================================================================");
    $display("\t\t\tPC PLUS 4\t\t\t");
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