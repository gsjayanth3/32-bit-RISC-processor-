//RSI
module rsi(
    clk,
    reset,
    rsi_en,
    update,
    rup,
    rob_tag,
    rd,
    rs1,
    rs2,
    q_j,
    q_k
);

    input clk, reset, update, rsi_en;

    input [3:0] rup, rd, rs1, rs2;
    input [2:0] rob_tag;

    output reg [2:0] q_j, q_k;

    reg [2:0] reg_status [15:0];

    integer i;

    always @(posedge clk) begin

        if(reset) begin

            for(i = 0; i < 16; i = i + 1)
                reg_status[i] <= 3'b0;

            q_j <= 3'b0;
            q_k <= 3'b0;

        end

        else if(rsi_en) begin

            // Clear mapping on ROB commit
            if(update)
                reg_status[rup] <= 3'b0;

            // Read source dependencies
            q_j <= reg_status[rs1];
            q_k <= reg_status[rs2];

            // Rename destination register
            reg_status[rd] <= rob_tag;

        end

    end

endmodule
