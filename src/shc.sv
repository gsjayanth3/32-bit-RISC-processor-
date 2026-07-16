// Structural Hazard Check

module sh_check(clk,reset,address,opcode,rob_full,rob_tag,rs_full,f_unit,rsi_en,rs_en,RegRead,tag_out,stall,rd_in,rd_out,write_opcode,dest);
  input clk,reset,rob_full;
  input [8:1] rs_full;
  input [3:0]f_unit;
  input [2:0]rob_tag;
  input [3:0]rd_in;
  input [7:0]address;
  input [4:0]opcode;
  output reg [3:0]rd_out;
  output reg rsi_en,RegRead,rs_en,stall;
  output reg [4:0]write_opcode;
  output reg [7:0]dest;
  output reg [2:0] tag_out;
  reg [15:0]rslines;
  reg [3:0]funit;
integer i;
 always @ (posedge clk) begin
if (reset) begin
rsi_en <= 0;
rs_en <= 0;
RegRead <= 0;
       stall <= 0;
      tag_out <= 0;
      rd_out <=0;
      write_opcode <=0;
      dest<=0;
      for(i = 0;i<16;i=i+1)
        rslines[i] <= 0;
end
   else begin
     rslines <= rs_full;
     case (opcode)
       5'b00011 : funit = 4'b0001;
       5'b00100 : funit = 4'b0010;
       5'b00101 : funit = 4'b0011;
       5'b00110 : funit = 4'b0100;
       5'b00111 : funit = 4'b0101;
       5'b01000 : funit = 4'b0110;
       5'b01001 : funit = 4'b0111;
       5'b10000 : funit= 4'b1000;
       5'b10001 : funit = 4'b1000;
     endcase
     
     if(rob_full == 1 || rslines[funit] == 1) begin
      stall <= 1;
       rd_out <= 0;
       tag_out <= 0;
       rs_en <= 0;
       rsi_en <= 0;
       RegRead <= 0;
     end
     else begin
       rd_out <= rd_in;
       tag_out <= rob_tag;
       if(funit == 4'b1000)
         rsi_en <= 0;
       else
         rsi_en <=1;
       rs_en <= 1;
       RegRead <= 1;
       stall <= 0 ;
       write_opcode <= opcode;
       if(opcode == 5'b00010) begin
         dest <= address;
       end
       else begin
         dest[7:4] <= rd_in;
         dest[3:0] <= 0;
       end
     end
       
     end
   end
endmodule
