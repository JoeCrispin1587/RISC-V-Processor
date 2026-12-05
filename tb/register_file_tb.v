`timescale 1ns/1ps
module register_file_tb #(parameter DATA_WIDTH =32,parameter ADDR_WIDTH = 5 );
reg  clk , rst , reg_write;
reg [ADDR_WIDTH-1 : 0] rs1_addr ,rs2_addr , rd_addr;
reg [DATA_WIDTH-1:0] rd_data;
wire [DATA_WIDTH-1:0] rs1_data , rs2_data;

localparam REG_COUNT= 2**ADDR_WIDTH;

reg [DATA_WIDTH-1:0] expected_rs1_data , expected_rs2_data ;

register_file #(.DATA_WIDTH(DATA_WIDTH), .ADDR_WIDTH(ADDR_WIDTH)) 
dut (.clk(clk),.rst(rst), .reg_write(reg_write),
.rs1_addr(rs1_addr),.rs2_addr(rs2_addr),.rd_addr(rd_addr),
.rd_data(rd_data),.rs1_data(rs1_data),.rs2_data(rs2_data));

integer total_checks;
integer error_count;
integer i;

task check_read ;
input[4:0] case_number;
input [DATA_WIDTH-1:0] actual_rs1_data , actual_rs2_data ,expected_rs1_data , expected_rs2_data;
begin 
    total_checks = total_checks + 1;
    if (actual_rs1_data !== expected_rs1_data ) begin 
        $display("[FAIL] TC%0d | ACTUAL_RS1_DATA : %h | EXPECTED_RS1_DATA : %h",case_number,actual_rs1_data,expected_rs1_data);
        error_count = error_count + 1;
    end
    else if (actual_rs2_data !== expected_rs2_data) begin
        $display("[FAIL] TC%0d | ACTUAL_RS2_DATA : %h | EXPECTED_RS2_DATA : %h",case_number,actual_rs2_data,expected_rs2_data);
        error_count = error_count + 1;
    end
    else begin
        $display("[PASS] TC%0d | RS1_DATA : %h | RS2_DATA : %h" ,case_number , actual_rs1_data,actual_rs2_data);
    end
end
endtask 

task write_register ;
input [ADDR_WIDTH-1:0] write_addr;
input [DATA_WIDTH-1:0] write_data;
begin 
    @(negedge clk) begin 
        reg_write = 1;
        rd_addr = write_addr;
        rd_data = write_data;
    end @(posedge clk) begin
        #1;
        reg_write = 0;
    end
end
endtask

task read_register ;
input [ADDR_WIDTH-1:0] read_addr1,read_addr2 ;
begin
rs1_addr = read_addr1;
rs2_addr = read_addr2;
#1;
end
endtask

initial begin 
    total_checks =0;
    error_count =0;
    clk =0;
    rst =1;
    reg_write=0;
    rd_addr=0;rs1_addr=0;rs2_addr=0;
    rd_data=0;
    i=0;
    expected_rs1_data=0;expected_rs2_data=0;
    $dumpfile("build/register_file.vcd");
    $dumpvars(0,register_file_tb);
    //TC01
    rst=1;reg_write=0;rs1_addr=1;rs2_addr=31;expected_rs1_data=32'h00000000;expected_rs2_data=32'h00000000; @(negedge clk) check_read(5'd1,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC02A
    rst=0;expected_rs1_data=32'h00000005;expected_rs2_data=32'h00000000; read_register(1,2) ;write_register(1,32'h00000005) ;check_read(5'd2,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC02B
    rst=0;expected_rs1_data=32'h00000005;expected_rs2_data=32'h0000000A; read_register(1,2) ;write_register(2,32'h0000000A) ;check_read(5'd2,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC02C
    rst=0;expected_rs1_data=32'h0000000A;expected_rs2_data=32'h0000000F; read_register(2,3) ;write_register(3,32'h0000000F) ;check_read(5'd2,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC03A
    rst=0;expected_rs1_data=32'h00000005;expected_rs2_data=32'h0000000F; read_register(1,3) ;check_read(5'd3,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC03B
    rst=0;expected_rs1_data=32'h0000000F;expected_rs2_data=32'h0000000A; read_register(3,2) ;check_read(5'd3,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC03C
    rst=0;expected_rs1_data=32'h0000000A;expected_rs2_data=32'h0000000A; read_register(2,2) ;check_read(5'd3,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC04
    @(negedge clk) rst=0;reg_write=0; rd_addr = 1 ; rd_data = 32'hFFFFFFFF;expected_rs1_data=32'h00000005;expected_rs2_data=32'h0000000A; read_register(1,2) ;@(posedge clk) #1 check_read(5'd4,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC05A
    @(negedge clk) rst=0; reg_write = 1;rd_addr = 1 ; rd_data = 32'hDEADBEEF;expected_rs1_data = 32'h00000005; expected_rs2_data = 32'h0000000A;read_register(1,2); check_read(5'd5,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data) ;
    //TC05B
    rst=0; reg_write = 1;expected_rs1_data = 32'hDEADBEEF; expected_rs2_data = 32'h0000000A;@(posedge clk) #1 read_register(1,2); check_read(5'd5,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data) ; reg_write =0;
    //TC06
    rst=0;expected_rs1_data=32'h00000000;expected_rs2_data=32'h00000000; read_register(0,0) ;write_register(0,32'hFFFFFFFF) ;check_read(5'd6,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC07
    rst=0;expected_rs1_data=32'hFFFFFFFF;expected_rs2_data=32'hDEADBEEF; read_register(31,1) ;write_register(31,32'hFFFFFFFF) ;check_read(5'd7,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC08A
    @(negedge clk)rst=1;reg_write=1; rd_addr=1;rd_data=32'hFFFFFFFF;expected_rs2_data=32'hFFFFFFFF;expected_rs1_data=32'hDEADBEEF; read_register(1,31);check_read(5'd8,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    //TC08B
    @(posedge clk) #1 expected_rs1_data=32'h00000000;expected_rs2_data=32'h00000000; read_register(1,31);check_read(5'd8,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data); rst=0;reg_write=0;
    //TC09A
    for (i=1;i<REG_COUNT;i=i+1)begin
        rst=0;
        reg_write=0;
        rs1_addr=i;
        rs2_addr=REG_COUNT-i-1;
        write_register(i,32'hA5000000 + i);
    end
    //TC09B
    for (i=0;i<REG_COUNT;i=i+1)begin
        rs1_addr=i;
        rs2_addr=REG_COUNT-i-1;
        expected_rs1_data = (rs1_addr != 0) ? 32'hA5000000 + rs1_addr : 32'd0;
        expected_rs2_data = (rs2_addr != 0) ? 32'hA5000000 + rs2_addr : 32'd0;
        read_register(rs1_addr,rs2_addr); check_read(5'd9,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    end
    //TC09C
    @(negedge clk) rst =1; reg_write = 0;
    @(posedge clk) #1 rst = 0;
    for (i=0;i<REG_COUNT;i=i+1)begin
        
        rs1_addr=i;
        rs2_addr=REG_COUNT-i-1;
        expected_rs1_data=0;
        expected_rs2_data=0;
        read_register(rs1_addr,rs2_addr); check_read(5'd9,rs1_data,rs2_data,expected_rs1_data,expected_rs2_data);
    end

    #10; $display("====================================================================");
    $display("\t\t\tRegister File\t\t\t");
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


