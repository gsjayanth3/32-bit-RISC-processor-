module rsi_tb;

    reg clk, reset, rsi_en, update;
    reg [3:0] rup, rd, rs1, rs2;
    reg [2:0] rob_tag;

    wire [2:0] q_j, q_k;

    rsi dut(
        .clk(clk),
        .reset(reset),
        .rsi_en(rsi_en),
        .update(update),
        .rup(rup),
        .rd(rd),
        .rs1(rs1),
        .rs2(rs2),
        .rob_tag(rob_tag),
        .q_j(q_j),
        .q_k(q_k)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        rsi_en = 0;
        update = 0;
        rup = 4'b0000;
        rd = 4'b0000;
        rs1 = 4'b0000;
        rs2 = 4'b0000;
        rob_tag = 3'b000;

        #10 reset = 0;

        #10 rsi_en = 1;
        rd = 4'b0001; // Rename register 1
        rob_tag = 3'b001; // Assign ROB tag 1
        
        #10 update = 1; // Commit the instruction
        rup = 4'b0001; // Update register 1 

        #10 update = 0; // Stop committing

        #10 rd = 4'b0010; // Rename register 2
        rob_tag = 3'b010; // Assign ROB tag 2

        #10 rd = 4'b0011; // Rename register 3
        rob_tag = 3'b011; // Assign ROB tag 3

        #10 rs1 = 4'b0001; // Read register 1
        #10 rs2 = 4'b0010; // Read register 2
        #10 rs2 = 4'b0011; // Read register 3


        #20 $finish;

    end

    initial begin
        $dumpfile("rsi_tb.vcd");
        $dumpvars(0, rsi_tb);
    end

endmodule