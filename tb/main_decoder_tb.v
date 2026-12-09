`timescale 1ns/1ps
module main_decoder_tb;
reg [6:0] opcode;
wire reg_write,mem_write,alu_src,branch,jump;
wire [1:0] result_src,alu_op;
wire [2:0] imm_src;

main_decoder dut (.opcode(opcode),.reg_write(reg_write),.mem_write(mem_write),.alu_src(alu_src),.branch(branch),.jump(jump),
.result_src(result_src),.alu_op(alu_op),.imm_src(imm_src));

reg [11:0] expected_controls;
wire [11:0] actual_controls;
integer total_checks;
integer error_count;
assign actual_controls = {reg_write, mem_write, alu_src, result_src, imm_src, alu_op, branch, jump};

task check_controls;
input [3:0] case_number;
input [11:0] actual_value;
input [11:0] expected_value;

begin 
    total_checks = total_checks + 1;
    if (actual_value !== expected_value ) begin
        $display("[FAIL] TC%0d | Actual CONTROL : %b | Expected CONTROL : %b", case_number , actual_value,expected_value);
        error_count = error_count + 1;
    end else $display("[PASS] TC%0d | Actual CONTROL : %b | Expected CONTROL : %b", case_number , actual_value,expected_value);
end
endtask

initial begin
    total_checks = 0;
    error_count = 0;
    $dumpfile("build/main_decoder.vcd");
    $dumpvars(0,main_decoder_tb);

    opcode = 7'b0110011; expected_controls = 12'b1_0_0_00_000_10_0_0; #10; check_controls(4'd1,actual_controls,expected_controls);
    opcode = 7'b0010011; expected_controls = 12'b1_0_1_00_000_11_0_0; #10; check_controls(4'd2,actual_controls,expected_controls);
    opcode = 7'b0000011; expected_controls = 12'b1_0_1_01_000_00_0_0; #10; check_controls(4'd3,actual_controls,expected_controls);
    opcode = 7'b0100011; expected_controls = 12'b0_1_1_00_001_00_0_0; #10; check_controls(4'd4,actual_controls,expected_controls);
    opcode = 7'b1100011; expected_controls = 12'b0_0_0_00_010_01_1_0; #10; check_controls(4'd5,actual_controls,expected_controls);
    opcode = 7'b1101111; expected_controls = 12'b1_0_0_10_100_00_0_1; #10; check_controls(4'd6,actual_controls,expected_controls);
    opcode = 7'b1111111; expected_controls = 12'b0_0_0_00_000_00_0_0; #10; check_controls(4'd7,actual_controls,expected_controls);
    opcode = 7'b0000000; expected_controls = 12'b0_0_0_00_000_00_0_0; #10; check_controls(4'd8,actual_controls,expected_controls);
    opcode = 7'b1110011; expected_controls = 12'b0_0_0_00_000_00_0_0; #10; check_controls(4'd9,actual_controls,expected_controls);
    opcode = 7'b0110111; expected_controls = 12'b0_0_0_00_000_00_0_0; #10; check_controls(4'd10,actual_controls,expected_controls);
    opcode = 7'b0010111; expected_controls = 12'b0_0_0_00_000_00_0_0; #10; check_controls(4'd11,actual_controls,expected_controls);
    opcode = 7'b1100111; expected_controls = 12'b0_0_0_00_000_00_0_0; #10; check_controls(4'd12,actual_controls,expected_controls);

    #1; $display("====================================================================");
    $display("\t\t\tMain Decoder\t\t\t");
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