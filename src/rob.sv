//ROB

module rob(
    input clk,
    input reset,

    input [7:0] dest,
    input [4:0] opcode,

    output reg [2:0] rob_tag,
    output reg rob_full,

    output reg RegWrite,
    output reg MemRead,
    output reg MemWrite,

    output reg [31:0] value,

    input [31:0] cdb_value,
    input [2:0] cdb_tag,

    output reg [7:0] datamem_address,

    output reg actual_taken,
    input flush,

    output reg [2:0] mem_rob_tag,

    output reg [31:0] writeback_value,
    output reg [3:0] writeback_reg
);

    // =====================================================
    // ROB ENTRY FORMAT
    // =====================================================
    // opcode  : [4:0]
    // dest    : [7:0]
    // value   : [31:0]
    // ready   : 1 bit

    reg [4:0]  rob_opcode [7:0];
    reg [7:0]  rob_dest   [7:0];
    reg [31:0] rob_value  [7:0];
    reg        rob_ready  [7:0];
    reg        rob_valid  [7:0];

    reg [2:0] head;
    reg [2:0] tail;

    integer i;

    // =====================================================
    // FULL LOGIC
    // =====================================================

    always @(*) begin
        rob_full = (tail == head) && rob_valid[head];
    end

    // =====================================================
    // MAIN ROB LOGIC
    // =====================================================

    always @(posedge clk) begin

        if (reset) begin

            head <= 3'b000;
            tail <= 3'b000;

            rob_tag <= 3'b000;
            mem_rob_tag <=0;
	    actual_taken <= 0;

            RegWrite <= 1'b0;
            MemRead  <= 1'b0;
            MemWrite <= 1'b0;

            value <= 32'b0;

            datamem_address <= 8'b0;

            writeback_value <= 32'b0;
            writeback_reg   <= 4'b0;

            for (i = 0; i < 8; i = i + 1) begin
                rob_opcode[i] <= 5'b0;
                rob_dest[i]   <= 8'b0;
                rob_value[i]  <= 32'b0;
                rob_ready[i]  <= 1'b0;
                rob_valid[i]  <= 1'b0;
            end

        end
        else begin

            // =============================================
            // DEFAULT CONTROL SIGNALS
            // =============================================

            RegWrite <= 1'b0;
            MemRead  <= 1'b0;
            MemWrite <= 1'b0;
            // =============================================
            // ISSUE / ALLOCATION
            // =============================================

            if (!rob_full) begin

                rob_opcode[tail] <= opcode;
                rob_dest[tail]   <= dest;

                rob_ready[tail] <= 1'b0;
                rob_valid[tail] <= 1'b1;

                rob_tag <= tail;

                tail <= tail + 1'b1;
            end

            // =============================================
            // CDB WRITEBACK
            // =============================================

            if (rob_valid[cdb_tag]) begin

                rob_value[cdb_tag] <= cdb_value;
                rob_ready[cdb_tag] <= 1'b1;

            end

            // =============================================
            // LOAD HANDLING
            // =============================================

            if (rob_valid[head] &&
                rob_opcode[head] == 5'b00001 &&
                !rob_ready[head]) begin

                MemRead <= 1'b1;
				mem_rob_tag <= head;
                datamem_address <= rob_value[head][7:0];
                

            end

            // =============================================
            // COMMIT STAGE
            // =============================================

            if (rob_valid[head] && rob_ready[head]) begin

                // =========================================
                // LDR
                // =========================================

                if (rob_opcode[head] == 5'b00001) begin

                    RegWrite <= 1'b1;

                    writeback_value <= rob_value[head];
                    writeback_reg   <= rob_dest[head][3:0];

                    value <= rob_value[head];

                end

                // =========================================
                // STR
                // =========================================

                else if (rob_opcode[head] == 5'b00010) begin

                    MemWrite <= 1'b1;

                    datamem_address <= rob_dest[head];
                    value <= rob_value[head];

                end

                // =========================================
                // ARITHMETIC + CMP + AND
                // =========================================

                else if (
                    (rob_opcode[head] >= 5'b00011 &&
                     rob_opcode[head] <= 5'b01001)
                ) begin

                    RegWrite <= 1'b1;

                    writeback_value <= rob_value[head];
                    writeback_reg   <= rob_dest[head][3:0];

                    value <= rob_value[head];

                end

                // =========================================
                // BRANCHES
                // =========================================

                else if (
                    rob_opcode[head] == 5'b10000 ||
                    rob_opcode[head] == 5'b10001
                ) begin

                  actual_taken <= rob_value[head][0];

                end

                // =========================================
                // REMOVE COMMITTED ENTRY
                // =========================================

                rob_valid[head] <= 1'b0;
                rob_ready[head] <= 1'b0;

                head <= head + 1'b1;

            end

            // =============================================
            // FLUSH LOGIC
            // =============================================

            if (flush) begin

                i = head + 1'b1;

                while (i != tail) begin

                    rob_valid[i] <= 1'b0;
                    rob_ready[i] <= 1'b0;

                    i = i + 1'b1;

                end

                tail <= head + 1'b1;

            end

        end
    end

     always @(posedge clk) begin
    $display("ROB");
    $display("head=%0d tail=%0d", head, tail);

    for (int i=0; i<8; i++) begin
        $display("[%0d] V=%b R=%b Dest=%0d Opcode=%0d Value=%h",
                 i,
                 rob_valid[i],
                 rob_ready[i],
                 rob_dest[i],
                 rob_opcode[i],
                 rob_value[i]);
    end
end

endmodule
