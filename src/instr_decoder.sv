//Instruction decoder

module instruction_decoder(
 
  input [31:0] instruction,
  output reg [7:0] address,label,
  output reg [3:0] rd,rs1,rs2,
  output reg [4:0] opcode);
 
  always_comb begin
    opcode= instruction[31:27];
 
  case(opcode)
    5'b00011 : begin //ADD
      rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
      address = 0;
      label = 0;
    end
   
    5'b00100 : begin //SUB
      rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
        address = 0;
        label = 0;
    end
   
    5'b00101 : begin //OR
       rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
        address = 0;
        label = 0;
    end
   
   
    5'b00110 : begin //NOT
       rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
        address = 0;
        label = 0;
    end
   
   
    5'b00111 : begin //XOR
      rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
        address = 0;
        label = 0;
    end
   
   
    5'b00001 : begin //LOAD
       rd = instruction[26:23];
      address = instruction[22:15];
      rs1 = 0;
      rs2 = 0;
      label = 0;
    end
   
    5'b00010 : begin //STORE
        rd = instruction[26:23];
        address = instruction[22:15];
        label = 0;
        rs1 = 0;
        rs2 = 0;
    end
   
    5'b10000 : begin //BNE
      label = instruction[26:19];
      address = 0;
        rs1 = 0;
        rs2 = 0;
        rd = 0;

    end
   
   
    5'b10001 : begin //BEQ
      label = instruction[26:19];
      address = 0;
        rs1 = 0;
        rs2 = 0;
        rd = 0;
    end
   
   
    5'b01000 : begin //CMP
      rs1 = instruction[26:23];
      rs2 = instruction[22:19];
      address = 0;
        label = 0;
            rd = 0;
    end
    5'b01001 : begin //AND
       rd = instruction[26:23];
      rs1 = instruction[22:19];
      rs2 = instruction[18:15];
        address = 0;
            label = 0;
    end
   default : begin
      rd = 0;
      rs1 = 0;
      rs2 = 0;
      address = 0;
      label = 0;
    end
  endcase
  end
endmodule 