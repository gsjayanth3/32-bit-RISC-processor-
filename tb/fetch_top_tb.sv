interface fetchtopif;

  logic clk;
  logic reset;
  logic [7:0] address;
  logic [7:0] label;
  logic prediction;
  logic stall;
  logic flush;
  logic [7:0] flush_address;
  logic [31:0] instruction;
  logic actual_taken;

endinterface

module fetch_top_tb;

  fetchtopif fti();

  instruction_memory imem(
    .address(fti.address),
    .instruction(fti.instruction)
  );

  pc pc_inst(
    .clk(fti.clk),
    .reset(fti.reset),
    .prediction(fti.prediction),
    .stall(fti.stall),
    .flush(fti.flush),
    .label(fti.label),
    .flush_address(fti.flush_address),
    .address(fti.address)
  );

  branch_predictor bp_inst(
    .clk(fti.clk),
    .reset(fti.reset),
    .instruction(fti.instruction),
    .actual_taken(fti.actual_taken),
    .prediction(fti.prediction),
    .label(fti.label)
  );

  flush_control fc_inst(
    .clk(fti.clk),
    .reset(fti.reset),
    .address(fti.address),
    .prediction(fti.prediction),
    .actual_taken(fti.actual_taken),
    .flush(fti.flush),
    .flush_address(fti.flush_address),
    .instruction(fti.instruction)
  );
  
  

  initial begin
    fti.clk = 0;
    fti.reset = 1;
    fti.stall = 0;
    fti.actual_taken = 1;

      // Toggle clock every 5 time units
   #10 fti.reset = 0; 
   #30 fti.actual_taken = 0;
   #40 fti.actual_taken = 1;
   #50 fti.actual_taken = 0;
   #150;
    $finish;
  end
  always #5 fti.clk = ~fti.clk; // Clock generation

  initial begin
    $dumpfile("sim/fetch_top_tb.vcd");
    $dumpvars(0, fetch_top_tb);
  end

endmodule