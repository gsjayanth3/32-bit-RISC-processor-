module rs_control(
    rsc_en,
    clk,
    reset,
    opcode,
    rob_tag,
    q_j,
    q_k,
    v_j,v_k,
    rs_full_in,
    rsfull,
    rs_qj,rs_qk,rs_vk,rs_vj,rs_opcode,rs_robtag,
    funit
);
  output reg [2:0]rs_qj[8:1];
  output reg [2:0]rs_qk[8:1];
  output reg [31:0]rs_vj[8:1];
  output reg [31:0]rs_vk[8:1];
  output reg [4:0]rs_opcode[8:1];
  output reg [2:0]rs_robtag[8:1];
    input rsc_en, clk, reset;
    input [2:0]rob_tag;
  input [8:1]rs_full_in;
    input [4:0] opcode;
    input [2:0] q_j, q_k;
  input [31:0] v_j,v_k;

    output reg [3:0] funit;
  output reg [8:1] rsfull;


    // combinational decode
    reg [3:0] next_funit;

    always @(*) begin

        case(opcode)

            5'b00011 : next_funit = 4'd1; // ADD
            5'b00100 : next_funit = 4'd2; // SUB
            5'b00101 : next_funit = 4'd3; // OR
            5'b00110 : next_funit = 4'd4; // NOT
            5'b00111 : next_funit = 4'd5; // XOR
            5'b01000 : next_funit = 4'd6; // CMP
            5'b01001 : next_funit = 4'd7; // AND
            5'b10000 : next_funit = 4'd8; //BNE
            5'b10001 : next_funit = 4'd8; //BEQ

            default  : next_funit = 4'd0;

        endcase

    end

    // sequential writes
    always @(posedge clk) begin

        if(reset) begin

            funit <= 0;

        end

        else if(rsc_en) begin
            // store selected FU
            funit <= next_funit;

            // RS write
          rs_opcode[next_funit] <= opcode;
          rs_robtag[next_funit] <= rob_tag;
          if (next_funit == 4'd8)
            rs_qj[next_funit] <= rob_tag-1;
          else
            rs_qj[next_funit] <= q_j;
            rs_qk[next_funit] <= q_k;

            // operand ready bits
          rs_vj[next_funit] <= v_j;
          rs_vk[next_funit] <= v_k;

        end

    end

endmodule
