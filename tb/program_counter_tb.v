`timescale 1ns/1ps

module program_counter_tb #(parameter DATA_WIDTH=32) ;
reg clk,rst,pc_en;
reg [DATA_WIDTH-1:0] next_pc;
wire [DATA_WIDTH-1:0] pc;

program_counter dut (
    .clk(clk),.rst(rst),.pc_en(pc_en),
    .next_pc(next_pc),.pc(pc)
);
reg [DATA_WIDTH-1:0] expected_pc;
integer error_count;
integer total_checks;

initial begin 
    clk = 0 ;
    rst = 1;
    pc_en = 0;
    expected_pc =0;
    error_count =0;
    total_checks =0;
    next_pc = {DATA_WIDTH{1'b0}};
    $dumpfile("build/program_counter.vcd"); // naming the vcd files
    $dumpvars(0,program_counter_tb); // records all signal changes in the program_counter_tb
    $monitor("Time = %t | Clock = %b | rst = %b | PC_ENABLE = %b | Next_PC = %h | Current_PC = %h", $time,clk, rst, pc_en,next_pc,pc);
    #10; rst = 0; pc_en = 1; next_pc = 4; expected_pc=4;
    #10; next_pc = 8; expected_pc=8;
    #10; next_pc = 12; expected_pc=12;
    #10; pc_en=0; next_pc=16; expected_pc =12 ;
    #10; next_pc=20; expected_pc =12 ;
    #10; pc_en=1; next_pc=24; expected_pc = 24 ;
    #10; rst = 1; pc_en = 1; next_pc = 28 ;expected_pc = 0;

    #10; $display("====================================================================");
    $display("\t\t\tProgram Counter\t\t\t");
    $display("====================================================================");
    $display("Total Checks : %d", total_checks);
    $display("Passed : %d", total_checks-error_count);
    $display("Failed : %d", error_count);
    if(!error_count) $display("PASS");
    else $display("FAIL");
    $display("====================================================================");
    $finish;
end

always #5 clk = ~ clk ;
always @(posedge clk)begin 
    #1;
    total_checks = total_checks + 1; 
    if (pc !== expected_pc) begin
        $display("[FAIL] Time: %t | Expected: %h | Actual: %h", $time , expected_pc ,pc);
        error_count = error_count + 1;
    end else $display("[PASS] Time: %t | Expected: %h | Actual: %h", $time , expected_pc ,pc);
end 
endmodule
