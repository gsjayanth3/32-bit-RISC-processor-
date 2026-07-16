//AND

module and_32bit (
    input  [31:0] a,
    input  [31:0] b,
    input  [2:0]  rob_tag,
    input         done,        // result ready signal

    output        req,
    output [34:0] y
);

    assign y   = {rob_tag, (a & b)};
    assign req = done;

endmodule

