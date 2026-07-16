//OR gate

module or_gate_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input  [2:0] rob_tag,

    input         valid,   // NEW: result ready signal

    output        req,
    output [34:0] Y
);

assign Y   = {rob_tag, (A | B)};
assign req = valid;

endmodule

