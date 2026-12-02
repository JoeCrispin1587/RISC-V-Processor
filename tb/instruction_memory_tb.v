`timescale 1ns / 1ps
module instruction_memory_tb # (parameter MEM_DEPTH = 256 ,parameter MEM_FILE = "programs/imem_test.hex");
reg [31:0] addr;
wire [31:0] instr;

reg [31:0] expected_instr;
integer total_checks;
integer error_count;

instruction_memory #(.MEM_DEPTH(MEM_DEPTH),.MEM_FILE(MEM_FILE)) dut (
    .addr(addr),
    .instr(instr)
);

task check_instruction ;
input [31:0] actual_instr;
input [31:0] expected_value;
input [3:0] case_number ;
begin
    total_checks = total_checks + 1;
    if (actual_instr !== expected_value) begin
        $display("[FAILED] TC%0d | ADDR : %h | EXPECTED : %h | ACTUAL : %h" , case_number , addr ,expected_value, actual_instr);
        error_count = error_count + 1;
    end else $display("[PASS] TC%0d | ADDR : %h | INSTR : %h", case_number,addr,actual_instr);
end
endtask

initial begin
    total_checks = 0;
    error_count = 0;
    $dumpfile("build/instruction_memory.vcd");
    $dumpvars(0,instruction_memory_tb); 
    addr = 32'h00000000 ; expected_instr = 32'h00500093; #10; check_instruction (instr,expected_instr,4'd1);
    addr = 32'h00000004 ; expected_instr = 32'h00A00113; #10; check_instruction (instr,expected_instr,4'd2);
    addr = 32'h00000008 ; expected_instr = 32'h002081B3; #10; check_instruction (instr,expected_instr,4'd2);
    addr = 32'h0000000C ; expected_instr = 32'h40208233; #10; check_instruction (instr,expected_instr,4'd2);
    addr = 32'h00000000 ; expected_instr = 32'h00500093; #10; check_instruction (instr,expected_instr,4'd3);
    addr = 32'h00000010 ; expected_instr = 32'h00000013; #10; check_instruction (instr,expected_instr,4'd4);
    addr = 32'h000003FC ; expected_instr = 32'h00000013; #10; check_instruction (instr,expected_instr,4'd5);
    addr = 32'h00000400 ; expected_instr = 32'h00000000; #10; check_instruction (instr,expected_instr,4'd6);
    addr = 32'h00000006 ; expected_instr = 32'h00000000; #10; check_instruction (instr,expected_instr,4'd7);
    addr = 32'h80000000 ; expected_instr = 32'h00000000; #10; check_instruction (instr,expected_instr,4'd8);
    #10; $display("====================================================================");
    $display("\t\t\tInstruction Memory\t\t\t");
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