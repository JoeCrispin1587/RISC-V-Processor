module instruction_memory #(parameter MEM_DEPTH = 256 ,parameter MEM_FILE = "programs/imem_test.hex") (
    input [31:0] addr,
    output reg [31:0] instr 
);

reg [31:0] mem_array [0:MEM_DEPTH-1]; // instruction_memory array for storing the hex values
localparam NOP = 32'h00000013; // declaring the instruction of RV32I for NOP
integer i;

initial begin
    for (i=0;i<MEM_DEPTH;i=i+1) begin  // initializing all the elements in mem_array as NOP
        mem_array[i] = NOP; // to prevent the rest of the values not present in the MEM_FILE being empty
    end
    $readmemh(MEM_FILE, mem_array);
end

reg [29:0] word_index; // eliminating the byte offset as this is a word index
always @(*) begin
    word_index = addr[31:2] ;
    if (addr[1:0]==2'b0 && word_index < MEM_DEPTH) begin // checks if offset is zero for word instr and word_index is not greater than 255
        instr = mem_array [word_index]; 
    end 
    else instr = 32'b0;
    
end 
endmodule
