//RegFile

module regfile(
    clk,
    reset,
    RegWrite,
    rd,
    value,
    rs1,
    rs2,
    op1,
    op2
);

    input clk, reset, RegWrite;

    input [3:0] rd, rs1, rs2;
    input [31:0] value;

    output reg [31:0] op1, op2;

    reg [31:0] gpr [0:15];

    integer i;

    always @(posedge clk) begin

        if(reset) begin

            for(i = 0; i < 16; i = i + 1)
                gpr[i] <= 32'b0;

            op1 <= 32'b0;
            op2 <= 32'b0;

        end

        else begin

            // Writeback
            if(RegWrite)
                gpr[rd] <= value;

            // Register reads
            op1 <= gpr[rs1];
            op2 <= gpr[rs2];

        end

    end

endmodule