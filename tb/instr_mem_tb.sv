module instr_mem_tb;
  logic [7:0] address;
  logic [31:0] instruction;

  instruction_memory uut(
    .address(address),
    .instruction(instruction)
  );

  initial begin
    // Initialize inputs
    address = 8'b00000000;

    // Test instruction memory
    #10 address = 8'b00000001;
    #10 address = 8'b00000010;

    // Finish simulation
    #20 $finish;
  end

  initial begin
    $dumpfile("sim/simem_sim.vcd");
    $dumpvars(0,uut);
  end

endmodule