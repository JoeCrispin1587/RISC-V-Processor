module instruction_fetch #(parameter RESET_ADDR = 32'h00000000,
parameter MEM_DEPTH = 256,
parameter MEM_FILE = "programs/imem_test.hex")(
    input clk,rst,pc_en,
    output [31:0] pc,instr,pc_plus_4
);

program_counter #(.DATA_WIDTH(32),.RESET_ADDR(RESET_ADDR))
u_pc (.clk(clk),.rst(rst),.pc_en(pc_en),.next_pc(pc_plus_4),.pc(pc)); // next_pc as pc_plus_4

instruction_memory #(.MEM_DEPTH(MEM_DEPTH),.MEM_FILE(MEM_FILE)) 
u_imem (.addr(pc),.instr(instr)); // address as pc

pc_plus4 u_pc_plus4 (.pc(pc), .pc_plus_4(pc_plus_4));

endmodule