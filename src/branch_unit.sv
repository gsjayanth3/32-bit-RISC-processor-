//Branch

module branch_unit(

    input        done,
    input     [31:0] e,
    input  [4:0] opcode,
    input [2:0]rob_tag,
    output       req,
    output reg  [34:0] branch

);

    // Request CDB writeback when branch result is ready
    assign req = done;

    always @(*) begin

        case(opcode)

            5'b10001 : begin
branch =  {rob_tag,31'b0,e[0]};   // BEQ
end
            5'b10000 : branch = {rob_tag,31'b0,!e[0]};   // BNE

            default  : branch = 35'b0;

        endcase

    end

endmodule
