//Adder

module parallel_adder_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    input  [2:0]  rob_tag,

    output        req,
    output [34:0] cdb_data
);

    wire [32:0] temp;

    assign temp = A + B + Cin;

    // request is simply "result ready"
    assign req = 1'b1;

    // {tag, value}
    assign cdb_data = {rob_tag, temp[31:0]};

endmodule

