module branch_predictor_tb;
    reg clk;
    reg reset;
    reg actual_taken;
    reg [31:0] instruction;
    reg [7:0] address;
    wire [7:0] label;
    wire [7:0] flush_address;
    wire prediction;
    wire flush;
    wire [1:0] prediction_state;

    branch_predictor uut (
        .clk(clk),
        .reset(reset),
        .actual_taken(actual_taken),
        .instruction(instruction),
        .address(address),
        .prediction(prediction),
        .flush(flush),
        .label(label),
        .flush_address(flush_address)
    );

    initial begin
        clk = 0;
        reset = 1;
        actual_taken = 0;
        instruction = 32'b0;
        address = 8'b0;

        #10 reset = 0;

        // Test case 1: Branch taken
        instruction = 32'b10000000000000000000000000000000; // Branch instruction
        actual_taken = 1;
        address = 8'h01;
        #10;

        // Test case 2: Branch not taken
        instruction = 32'b10000000000000000000000000000000; // Branch instruction
        actual_taken = 0;
        address = 8'h02;
        #10;

        // Test case 3: Another branch taken
        instruction = 32'b10000000000000000000000000000000; // Branch instruction
        actual_taken = 1;
        address = 8'h03;
        #10;

        // Test case 4: Another branch not taken
        instruction = 32'b10000000000000000000000000000000; // Branch instruction
        actual_taken = 0;
        address = 8'h04;
        #10;

        $finish;
    end

    always #5 clk = ~clk; // Clock generation

    initial begin
        $dumpfile("sim/bp_sim.vcd");
        $dumpvars(0, branch_predictor_tb);
    end
endmodule