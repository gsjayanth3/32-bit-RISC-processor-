module instr_decoder_tb;

  logic [31:0] instruction;
  logic [7:0] address,label;
  logic [3:0] rd,rs1,rs2;
  logic [4:0] opcode;

  instruction_decoder dut (
    .instruction(instruction),
    .address(address),
    .label(label),
    .rd(rd),
    .rs1(rs1),
    .rs2(rs2),
    .opcode(opcode)
  );

  initial begin
    // Test case for ADD instruction
    instruction = 32'b00011000000000010010001101000100; // opcode=00011, rd=0000, rs1=0001, rs2=0010
    #10;
    assert(opcode == 5'b00011);
    assert(rd == 4'b0000);
    assert(rs1 == 4'b0000);
    assert(rs2 == 4'b0010);
    assert(address == 8'b00000000);
    assert(label == 8'b00000000);
    #10;
    instruction = 32'b00011000000000100010001101000100; // opcode=00011, rd=0000, rs1=
    assert(opcode == 5'b00011);
    assert(rd == 4'b0000);
    assert(rs1 == 4'b0000);
    assert(rs2 == 4'b0100);
    assert(address == 8'b00000000);
    assert(label == 8'b00000000);

  end

endmodule