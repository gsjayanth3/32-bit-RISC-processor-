module risc_tb;

    // --- Signals ---
    logic clk;
    logic reset;
    
    // Optional: Monitor signals (internal to your top module)
    // Adjust these names to match your design's internal wires
    // logic [31:0] pc_out;
    // logic [31:0] alu_result;

    // --- Clock Generation ---
    // 10ns period = 100MHz
    always #5 clk = ~clk;

    // --- Device Under Test (DUT) Instantiation ---
    top dut (
        .clk   (clk),
        .reset (reset)
        // Add other ports like mem_ready or interrupts if applicable
    );

    // --- Test Stimulus ---
    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;

        // Apply Reset
        // Holding reset for a few cycles ensures all FFs are cleared
        repeat (5) @(posedge clk);
        reset = 0;
        $finish;
    end



endmodule
