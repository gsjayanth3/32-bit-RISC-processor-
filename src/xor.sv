//XOR gate

module xor_32bit (
    input  [31:0] a,
    input  [31:0] b,
    input  [2:0]  rob_tag,
    input         done,

    output        req,
    output [34:0] y
);

    assign y   = {rob_tag, (a ^ b)};
    assign req = done;

endmodule
