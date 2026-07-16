//Arbiter

module round_robin_cdb_arbiter_9 (

    input clk,
    input reset,

    // Requests (FU1–FU8 + MEM)
    input  [8:0] req,

    // 36-bit {tag,value}
    input  [34:0] fu1_data,
    input  [34:0] fu2_data,
    input  [34:0] fu3_data,
    input  [34:0] fu4_data,
    input  [34:0] fu5_data,
    input  [34:0] fu6_data,
    input  [34:0] fu7_data,
    input  [34:0] fu8_data,
    input  [34:0] mem_data,

    output reg [8:0] grant,
    output reg [34:0] cdb_out

);

    reg [3:0] pointer;
    integer i;
    integer index;
    reg found;

    always @(posedge clk) begin

        if(reset) begin
            pointer <= 0;
            grant   <= 9'd0;
            cdb_out <= 36'd0;
        end
        else begin

            grant   = 9'd0;
            cdb_out = 35'd0;
            found   = 1'b0;

            for(i = 0; i < 9; i = i + 1) begin

                index = (pointer + i) % 9;

                if(req[index] && !found) begin

                    grant[index] = 1'b1;

                    case(index)
                        0: cdb_out = fu1_data;
                        1: cdb_out = fu2_data;
                        2: cdb_out = fu3_data;
                        3: cdb_out = fu4_data;
                        4: cdb_out = fu5_data;
                        5: cdb_out = fu6_data;
                        6: cdb_out = fu7_data;
                        7: cdb_out = fu8_data;
                        8: cdb_out = mem_data;
                    endcase

                    pointer <= (index == 8) ? 0 : index + 1;
                    found = 1'b1;

                end
            end
        end
    end

endmodule

