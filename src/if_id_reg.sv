//IF_ID register

module if_id(
input [31:0]instr_in,
input clk,reset,flush,stall,
output reg [31:0]instr_out);

always @(posedge clk) begin

if(reset)
instr_out<=32'b0;
else if(flush) instr_out <= 32'b0;
else if (stall) instr_out <= instr_out;
else
instr_out<=instr_in;
end
endmodule
