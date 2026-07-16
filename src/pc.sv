// Program Counter

module pc(
input clk,reset,prediction,stall,flush,
input[7:0] label,flush_address,
output reg [7:0] address);

  always @(posedge clk) begin
if(reset)
address=8'b0;
else begin
  
  if(flush)
    address = flush_address;
  else if(stall)
    address = address;
  else if(prediction)
    address=label;
  else
  address = address+1;
        end
end
endmodule
