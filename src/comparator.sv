//Comparator

module comparator (
    input  [31:0] a,
    input  [31:0] b,
    input  [2:0]  rob_tag,
    input         done,

    output        req,
    output [34:0] y
);

    wire eq;

    assign eq = (a == b);

    // {tag, 32-bit result (0/1)}
    assign y = {rob_tag, 31'd0, eq};

    assign req = done;

endmodule
