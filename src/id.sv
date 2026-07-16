//Instruction decoder

module instruction_decoder(
 
  input [31:0] instruction,
  output reg [7:0] address,label,
  output reg [3:0] rd,rs1,rs2,
  output reg [4:0] opcode);
 
  always @(*)begin
    opcode= instruction[31:27];
 
  case(opcode)
    5'b00011 : begin
      rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
    end
   
    5'b00100 : begin
      rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
    end
   
    5'b00101 : begin
       rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
    end
   
   
    5'b00110 : begin
       rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
    end
   
   
    5'b00111 : begin
      rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
    end
   
   
    5'b00001 : begin
       rd = instruction[26:23];
      address = instruction[22:15];
    end
   
    5'b00010 : begin
        rd = instruction[26:23];
      address = instruction[22:15];
    end
   
    5'b10000 : begin
      label = instruction[26:19];
    end
   
   
    5'b10001 : begin
      label = instruction[26:19];
    end
   
   
    5'b01000 : begin
      rs1 = instruction[26:23];
      rs2 = instruction[22:19];
    end
    5'b01001 : begin
       rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
    end
   
  endcase
  end
endmodule

