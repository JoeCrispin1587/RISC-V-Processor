`timescale 1ns/1ps
module instruction_fetch_tb;
reg clk,rst,pc_en;
wire [31:0] pc,instr,pc_plus_4;

instruction_fetch #(.RESET_ADDR(32'h00000000),.MEM_DEPTH(256),.MEM_FILE("programs/imem_test.hex"))
dut (.clk(clk),.rst(rst),.pc_en(pc_en),.pc(pc),.instr(instr),.pc_plus_4(pc_plus_4));

reg [31:0] expected_pc,expected_instr , expected_pc_plus_4;

integer total_checks;
integer error_count;

task check_fetch;
input [3:0] casenumber;
input [31:0] pc_actual,instr_actual,pc_plus_4_actual,expected_pc_value,expected_instr_value,expected_pc_plus_4_value;
begin
    total_checks = total_checks + 1; 
    if (pc_actual !== expected_pc_value) begin
        $display("[FAIL] TC%0d | Expected: %h | Actual: %h", casenumber , expected_pc_value ,pc_actual);
        error_count = error_count + 1;
    end
    else if (instr_actual !== expected_instr_value) begin
        $display("[FAIL] TC%0d | Expected: %h | Actual: %h", casenumber , expected_instr_value ,instr_actual);
        error_count = error_count + 1;
    end
    else if (pc_plus_4_actual !== expected_pc_plus_4_value) begin
        $display("[FAIL] TC%0d | Expected: %h | Actual: %h", casenumber, expected_pc_plus_4_value ,pc_plus_4_actual);
        error_count = error_count + 1;
    end
    else $display("[PASS] TC%0d | PC : %h | INSTR : %h | PC+4 : %h", casenumber,pc_actual,instr_actual,pc_plus_4_actual);
end
endtask

initial begin
    clk = 0;
    rst = 1;
    pc_en = 1;
    total_checks = 0;
    error_count = 0;
    $dumpfile("build/instruction_fetch.vcd");
    $dumpvars(0,instruction_fetch_tb);
    rst = 1; pc_en =1; expected_pc = 32'h00000000 ; expected_instr = 32'h00500093 ; expected_pc_plus_4 = 32'h00000004 ; @(negedge clk) ; check_fetch(4'd1,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =1; expected_pc = 32'h00000004 ; expected_instr = 32'h00A00113 ; expected_pc_plus_4 = 32'h00000008 ; @(negedge clk) ; check_fetch(4'd2,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =1; expected_pc = 32'h00000008 ; expected_instr = 32'h002081B3 ; expected_pc_plus_4 = 32'h0000000C ; @(negedge clk) ; check_fetch(4'd2,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =1; expected_pc = 32'h0000000C ; expected_instr = 32'h40208233 ; expected_pc_plus_4 = 32'h00000010 ; @(negedge clk) ; check_fetch(4'd2,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =0; expected_pc = 32'h0000000C ; expected_instr = 32'h40208233 ; expected_pc_plus_4 = 32'h00000010 ; @(negedge clk) ; check_fetch(4'd3,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =0; expected_pc = 32'h0000000C ; expected_instr = 32'h40208233 ; expected_pc_plus_4 = 32'h00000010 ; @(negedge clk) ; check_fetch(4'd4,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =0; expected_pc = 32'h0000000C ; expected_instr = 32'h40208233 ; expected_pc_plus_4 = 32'h00000010 ; @(negedge clk) ; check_fetch(4'd4,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =0; expected_pc = 32'h0000000C ; expected_instr = 32'h40208233 ; expected_pc_plus_4 = 32'h00000010 ; @(negedge clk) ; check_fetch(4'd4,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =1; expected_pc = 32'h00000010 ; expected_instr = 32'h00000013 ; expected_pc_plus_4 = 32'h00000014 ; @(negedge clk) ; check_fetch(4'd5,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =1; expected_pc = 32'h00000014 ; expected_instr = 32'h00000013 ; expected_pc_plus_4 = 32'h00000018 ; @(negedge clk) ; check_fetch(4'd6,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 1; pc_en =1; expected_pc = 32'h00000000 ; expected_instr = 32'h00500093 ; expected_pc_plus_4 = 32'h00000004 ; @(negedge clk) ; check_fetch(4'd7,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 0; pc_en =1; expected_pc = 32'h00000004 ; expected_instr = 32'h00A00113 ; expected_pc_plus_4 = 32'h00000008 ; @(negedge clk) ; check_fetch(4'd8,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    rst = 1; pc_en =0; expected_pc = 32'h00000000 ; expected_instr = 32'h00500093 ; expected_pc_plus_4 = 32'h00000004 ; @(negedge clk) ; check_fetch(4'd8,pc,instr,pc_plus_4,expected_pc,expected_instr,expected_pc_plus_4);
    #10; $display("====================================================================");
    $display("\t\t\tInstruction Fetch Unit\t\t\t");
    $display("====================================================================");
    $display("Total Checks : %d", total_checks);
    $display("Passed : %d", total_checks-error_count);
    $display("Failed : %d", error_count);
    if(!error_count) $display("FINAL RESULT : PASS");
    else $display("FINAL RESULT : FAIL");
    $display("====================================================================");
    $finish;
end

always #5 clk = ~ clk;

endmodule
    