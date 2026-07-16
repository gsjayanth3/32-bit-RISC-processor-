module rob_issue_tb;

    reg clk;
    reg reset;

    reg [7:0] dest;
    reg [4:0] opcode;

    wire [2:0] rob_tag;
    wire rob_full;

    wire RegWrite;
    wire MemRead;
    wire MemWrite;

    wire [31:0] value;

    reg [31:0] cdb_value;
    reg [2:0] cdb_tag;

    wire [7:0] datamem_address;

    wire actual_taken;
    reg flush;

    wire [2:0] mem_rob_tag;

    wire [31:0] writeback_value;
    wire [3:0] writeback_reg;

    rob rob_inst(
        .clk(clk),
        .reset(reset),

        .dest(dest),
        .opcode(opcode),

        .rob_tag(rob_tag),
        .rob_full(rob_full),

        .RegWrite(RegWrite),
        .MemRead(MemRead),
        .MemWrite(MemWrite),

        .value(value),

        .cdb_value(cdb_value),
        .cdb_tag(cdb_tag),

        .datamem_address(datamem_address),

        .actual_taken(actual_taken),
        .flush(flush),

        .mem_rob_tag(mem_rob_tag),

        .writeback_value(writeback_value),
        .writeback_reg(writeback_reg)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        dest = 0;
        opcode = 0;
        cdb_value = 0;
        cdb_tag = 0;
        flush = 0;

        #10 reset = 0;

        opcode = 5'b00001; // ADD
        dest = 8'h01;
        cdb_tag = 3'bxxx;

        #10;

        opcode = 5'b00010; // SUB
        dest = 8'h02;
        cdb_tag = 3'bxxx;

        #10;

        opcode = 5'b00011; // AND
        dest = 8'h03;   
        cdb_tag = 3'bxxx;
        #10;
        
        opcode = 5'b00100; // OR
        dest = 8'h04;
        cdb_tag = 3'bxxx;

        #10;

        opcode = 5'b00101; // XOR
        dest = 8'h05;
        cdb_tag = 3'bxxx;
        #10;

        opcode = 5'b00110; // CMP
        dest = 8'h06;
        cdb_tag = 3'bxxx;
        #10;

        opcode = 5'b00111; // LDR
        dest = 8'h07;   
        cdb_tag = 3'bxxx;
        #10;
        opcode = 5'b01000; // STR
        dest = 8'h08;
        cdb_tag = 3'bxxx;

        #120 $finish;
    end

   

    initial begin
        $dumpfile("rob_issue_tb.vcd");
        $dumpvars(0, rob_inst);
        $dumpvars(0, rob_issue_tb);
    end

endmodule