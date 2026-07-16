module not_gate_32bit (
    input  [31:0] A,
    input  [2:0]  rob_tag,
    input         done,        // execution complete signal

    output        req,
    output [34:0] Y
);

assign Y   = {rob_tag, (~A)};
assign req = done;

endmodule
