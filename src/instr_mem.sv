//Instruction memory

module instruction_memory(address,instruction);
input [7:0]address;
output reg [31:0]instruction;
reg [31:0] mem[0:255];

always @ (*)
instruction = mem[address];
initial begin
    
  // Initialize instruction memory with some values
  mem[0] = 32'b00001000000000001000000000000000; // NOP
  mem[1] = 32'b00001000100000010000000000000000; // Some instruction
  mem[2] = 32'b00011001000010000000000000000000; // Some instruction
  mem[3] = 32'b10000000000010100100001110000000; // Some instruction
end //Temporary memory file

endmodule
