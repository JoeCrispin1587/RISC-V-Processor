`timescale 1ns/1ps
module immediate_generator_tb;
reg [31:0] instr;
reg [2:0] imm_src;
wire [31:0] imm_ext;

immediate_generator dut (.instr(instr) ,.imm_src(imm_src) ,.imm_ext(imm_ext));

reg [31:0] expected_imm_ext;
integer total_checks;
integer error_count;

task check_imm ;
input [4:0] case_number;
input [31:0] actual_imm_ext , expected_value;
begin 
    total_checks = total_checks + 1;
    if (actual_imm_ext !== expected_value ) begin
        $display("[FAIL] TC%0d | Actual value : %h | Expected value : %h", case_number , actual_imm_ext,expected_value);
        error_count = error_count + 1;
    end else $display("[PASS] TC%0d | Actual value : %h | Expected value : %h", case_number , actual_imm_ext,expected_value);
end
endtask

initial begin 
    total_checks = 0;
    error_count = 0;
    $dumpfile("build/imm_gen.vcd");
    $dumpvars(0,immediate_generator_tb);
    instr = 32'd0;
    // I-Type
    imm_src = 3'b000; 
    instr = 32'h07F00013 ;expected_imm_ext = 32'h0000007F; #1; check_imm(5'd1 ,imm_ext,expected_imm_ext);
    instr = 32'h00000013 ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd2 ,imm_ext,expected_imm_ext);
    instr = 32'h7FF00013 ;expected_imm_ext = 32'h000007FF; #1; check_imm(5'd3 ,imm_ext,expected_imm_ext);
    instr = 32'hFFE00013 ;expected_imm_ext = 32'hFFFFFFFE; #1; check_imm(5'd4 ,imm_ext,expected_imm_ext);
    instr = 32'h80000013 ;expected_imm_ext = 32'hFFFFF800; #1; check_imm(5'd5 ,imm_ext,expected_imm_ext);
    // S-Type
    imm_src = 3'b001; 
    instr = 32'h06000FA3 ;expected_imm_ext = 32'h0000007F; #1; check_imm(5'd6 ,imm_ext,expected_imm_ext);
    instr = 32'h00000023 ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd7 ,imm_ext,expected_imm_ext);
    instr = 32'hFE000F23 ;expected_imm_ext = 32'hFFFFFFFE; #1; check_imm(5'd8 ,imm_ext,expected_imm_ext);
    instr = 32'h80000023 ;expected_imm_ext = 32'hFFFFF800; #1; check_imm(5'd9 ,imm_ext,expected_imm_ext);
    // B-Type
    imm_src = 3'b010; 
    instr = 32'h06000F63 ;expected_imm_ext = 32'h0000007E; #1; check_imm(5'd10 ,imm_ext,expected_imm_ext);
    instr = 32'h00000063 ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd11 ,imm_ext,expected_imm_ext);
    instr = 32'hFE000FE3 ;expected_imm_ext = 32'hFFFFFFFE; #1; check_imm(5'd12 ,imm_ext,expected_imm_ext);
    instr = 32'h80000063 ;expected_imm_ext = 32'hFFFFF000; #1; check_imm(5'd13 ,imm_ext,expected_imm_ext);
    // U-Type
    imm_src = 3'b011; 
    instr = 32'h00001037 ;expected_imm_ext = 32'h00001000; #1; check_imm(5'd14 ,imm_ext,expected_imm_ext);
    instr = 32'hFFFFF037 ;expected_imm_ext = 32'hFFFFF000; #1; check_imm(5'd15 ,imm_ext,expected_imm_ext);
    instr = 32'h00000037 ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd16 ,imm_ext,expected_imm_ext);
    // J-Type
    imm_src = 3'b100;
    instr = 32'h07E0006F ;expected_imm_ext = 32'h0000007E; #1; check_imm(5'd17 ,imm_ext,expected_imm_ext);
    instr = 32'h0000006F ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd18 ,imm_ext,expected_imm_ext);
    instr = 32'hFFFFF06F ;expected_imm_ext = 32'hFFFFFFFE; #1; check_imm(5'd19 ,imm_ext,expected_imm_ext);
    instr = 32'h7FFFF06F ;expected_imm_ext = 32'h000FFFFE; #1; check_imm(5'd20 ,imm_ext,expected_imm_ext);
    // Invalid Selector
    imm_src = 3'b101; instr = 32'h00000013 ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd21 ,imm_ext,expected_imm_ext);
    imm_src = 3'b110; instr = 32'hFFFFFFFF ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd22 ,imm_ext,expected_imm_ext);
    imm_src = 3'b111; instr = 32'h12345678 ;expected_imm_ext = 32'h00000000; #1; check_imm(5'd23 ,imm_ext,expected_imm_ext);

    #1; $display("====================================================================");
    $display("\t\t\tImmediate Generator\t\t\t");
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