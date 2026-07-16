//Program counter tb

module pc_tb;

  reg clk,reset,prediction,stall,flush;
  reg [7:0] label,flush_address;
  wire [7:0] address;

  pc uut(
    .clk(clk),
    .reset(reset),
    .prediction(prediction),
    .stall(stall),
    .flush(flush),
    .label(label),
    .flush_address(flush_address),
    .address(address)
  );

  initial begin
    // Initialize inputs
    clk = 0;
    reset = 1;
    prediction = 0;
    stall = 0;
    flush = 0;
    label = 8'b00000000;
    flush_address = 8'b00000000;

    // Wait for a few clock cycles
    #10 reset = 0;

    // Test normal incrementing of address
    #10 prediction = 0; stall = 0; flush = 0; // Address should increment
    #10 prediction = 1; label = 8'b00000100; // Address should jump to label
    #10 prediction = 0; stall = 1; // Address should hold
    #10 stall = 0; flush = 1; flush_address = 8'b00001000; // Address should jump to flush_address
    #10 flush = 0; // Address should increment again

    // Finish simulation
    #20 $finish;
  end

  always #5 clk = ~clk; // Clock generation

  initial begin
        $dumpfile("pc_sim.vcd");
        $dumpvars();

  end

endmodule

