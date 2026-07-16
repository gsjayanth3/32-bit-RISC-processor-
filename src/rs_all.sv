//Reservation stations

//Each module write with this template

//1

module reserve_station1(
    clk,
    reset,
    cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    oprnd2,
    opcode,
    rob_tag,
  rsop,rsvj,rsvk,rsqj,rsqk,rstag
);

    input clk, reset;
    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [2:0]rsqj,rsqk;
  input [31:0]rsvj,rsvk;
  input [2:0]rstag;

    output reg [31:0] oprnd1, oprnd2;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    reg [80:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 <= 0;
            oprnd2 <= 0;
            opcode <= 0;
            rob_tag <= 0;

            rs_full <= 0;

            for(i = 0; i < 3; i = i + 1)
              rsfields[i] <= 0;

        end

        else begin
          
                      

                if(!rsfields[0][78]) begin

                  

                  rsfields[0][77:73] <= rsop;
                  rsfields[0][72:70] <= rstag;

                  rsfields[0][69:67] <= rsqj;
                  rsfields[0][66:64] <= rsqk;

                    if(rsqj == 0) begin
                      rsfields[0][63:32] <= rsvj;
                      rsfields[0][80] <= 1;
                    end
                    else
                      rsfields[0][80] <= 0;

                    if(rsqk == 0) begin
                      rsfields[0][31:0] <= rsvk;
                      rsfields[0][79] <= 1;
                    end
                    else
                      rsfields[0][79] <= 0;

                end

                else if(!rsfields[1][78]) begin

                  rsfields[1][78] <= 1;

                  rsfields[1][77:73] <= rsop;
                  rsfields[1][72:70] <= rstag;

                  rsfields[1][69:67] <= rsqj;
                  rsfields[1][66:64] <= rsqk;

                    if(rsqj == 0) begin
                      rsfields[1][63:32] <= rsvj;
                      rsfields[1][80] <= 1;
                    end
                    else
                      rsfields[1][80] <= 0;

                    if(rsqk == 0) begin
                      rsfields[1][31:0] <= rsvk;
                      rsfields[1][79] <= 1;
                    end
                    else
                      rsfields[1][79] <= 0;

                end

                else if(!rsfields[2][78]) begin

                  rsfields[2][78] <= 1;

                  rsfields[2][77:73] <= rsop;
                  rsfields[2][72:70] <= rstag;

                  rsfields[2][69:67] <= rsqj;
                  rsfields[2][66:64] <= rsqk;

                  if(rsqj == 0) begin
                    rsfields[2][63:32] <= rsvj;
                    rsfields[2][80] <= 1;
                    end
                    else
                      rsfields[2][80] <= 0;

                  if(rsqk == 0) begin
                    rsfields[2][31:0] <= rsvk;
                    rsfields[2][79] <= 1;
                    end
                    else
                      rsfields[2][79] <= 0;

                end

           

            

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][78]) begin

                    if(!rsfields[i][80] &&
                       rsfields[i][69:67] == cdb_tag) begin

                      rsfields[i][63:32] <= cdb_value;
                      rsfields[i][80] <= 1;

                    end

                    if(!rsfields[i][79] &&
                       rsfields[i][66:64] == cdb_tag) begin

                      rsfields[i][31:0] <= cdb_value;
                      rsfields[i][79] <= 1;

                    end

                end

            end

            if(
               rsfields[0][80] &&
               rsfields[0][79]) begin

                oprnd1 = rsfields[0][63:32];
                oprnd2 = rsfields[0][31:0];

                opcode = rsfields[0][77:73];
                rob_tag = rsfields[0][72:70];

              rsfields[0] <= 0;

            end

            else if(rsfields[1][78] &&
                    rsfields[1][80] &&
                    rsfields[1][79]) begin

                oprnd1 = rsfields[1][63:32];
                oprnd2 = rsfields[1][31:0];

                opcode = rsfields[1][77:73];
                rob_tag = rsfields[1][72:70];

              rsfields[1] <= 0;

            end

            if(rsfields[0][78] &&
  			 rsfields[0][80] &&
 			  rsfields[0][79]) begin

 			   oprnd1 <= rsfields[0][63:32];
  			  oprnd2 <= rsfields[0][31:0];

   			 opcode <= rsfields[0][77:73];
    			rob_tag <= rsfields[0][72:70];

   				 rsfields[0] <= 0;

end



        end

    end

endmodule

//2

module reserve_station2(
    clk,
    reset,
    cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    oprnd2,
    opcode,
    rob_tag,
  rsop,rsvj,rsvk,rsqj,rsqk,rstag
);

    input clk, reset;
    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [2:0]rsqj,rsqk;
  input [31:0]rsvj,rsvk;
  input [2:0]rstag;

    output reg [31:0] oprnd1, oprnd2;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    reg [80:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            rs_full = 0;

            for(i = 0; i < 3; i = i + 1)
                rsfields[i] = 0;

        end

        else begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            if(rsfields[0][78] &&
               rsfields[1][78] &&
               rsfields[2][78])

                rs_full = 1;

            else
                rs_full = 0;

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][78]) begin

                    if(!rsfields[i][80] &&
                       rsfields[i][69:67] == cdb_tag) begin

                        rsfields[i][63:32] = cdb_value;
                        rsfields[i][80] = 1;

                    end

                    if(!rsfields[i][79] &&
                       rsfields[i][66:64] == cdb_tag) begin

                        rsfields[i][31:0] = cdb_value;
                        rsfields[i][79] = 1;

                    end

                end

            end

            if(rsfields[0][78] &&
               rsfields[0][80] &&
               rsfields[0][79]) begin

                oprnd1 = rsfields[0][63:32];
                oprnd2 = rsfields[0][31:0];

                opcode = rsfields[0][77:73];
                rob_tag = rsfields[0][72:70];

                rsfields[0] = 0;

            end

            else if(rsfields[1][78] &&
                    rsfields[1][80] &&
                    rsfields[1][79]) begin

                oprnd1 = rsfields[1][63:32];
                oprnd2 = rsfields[1][31:0];

                opcode = rsfields[1][77:73];
                rob_tag = rsfields[1][72:70];

                rsfields[1] = 0;

            end

            else if(rsfields[2][78] &&
                    rsfields[2][80] &&
                    rsfields[2][79]) begin

                oprnd1 = rsfields[2][63:32];
                oprnd2 = rsfields[2][31:0];

                opcode = rsfields[2][77:73];
                rob_tag = rsfields[2][72:70];

                rsfields[2] = 0;

            end

            if(!rs_full) begin

                if(!rsfields[0][78]) begin

                    rsfields[0][78] = 1;

                  rsfields[0][77:73] = rsop;
                    rsfields[0][72:70] = rstag;

                    rsfields[0][69:67] = rsqj;
                    rsfields[0][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[0][63:32] = rsvj;
                        rsfields[0][80] = 1;
                    end
                    else
                        rsfields[0][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[0][31:0] = rsvk;
                        rsfields[0][79] = 1;
                    end
                    else
                        rsfields[0][79] = 0;

                end

                else if(!rsfields[1][78]) begin

                    rsfields[1][78] = 1;

                    rsfields[1][77:73] = rsop;
                    rsfields[1][72:70] = rstag;

                    rsfields[1][69:67] = rsqj;
                    rsfields[1][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[1][63:32] = rsvj;
                        rsfields[1][80] = 1;
                    end
                    else
                        rsfields[1][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[1][31:0] = rsvk;
                        rsfields[1][79] = 1;
                    end
                    else
                        rsfields[1][79] = 0;

                end

                else if(!rsfields[2][78]) begin

                    rsfields[2][78] = 1;

                    rsfields[2][77:73] = rsop;
                    rsfields[2][72:70] = rstag;

                    rsfields[2][69:67] = rsqj;
                    rsfields[2][66:64] = rsqk;

                  if(rsqj == 0) begin
                        rsfields[2][63:32] = rsvj;
                        rsfields[2][80] = 1;
                    end
                    else
                        rsfields[2][80] = 0;

                  if(rsqk == 0) begin
                        rsfields[2][31:0] = rsvk;
                        rsfields[2][79] = 1;
                    end
                    else
                        rsfields[2][79] = 0;

                end

            end

        end

    end

endmodule
//3

module reserve_station3(
    clk,
    reset,
    cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    oprnd2,
    opcode,
    rob_tag,
  rsop,rsvj,rsvk,rsqj,rsqk,rstag
);

    input clk, reset;
    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [2:0]rsqj,rsqk;
  input [31:0]rsvj,rsvk;
   input [2:0]rstag;

    output reg [31:0] oprnd1, oprnd2;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    reg [80:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            rs_full = 0;

            for(i = 0; i < 3; i = i + 1)
                rsfields[i] = 0;

        end

        else begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            if(rsfields[0][78] &&
               rsfields[1][78] &&
               rsfields[2][78])

                rs_full = 1;

            else
                rs_full = 0;

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][78]) begin

                    if(!rsfields[i][80] &&
                       rsfields[i][69:67] == cdb_tag) begin

                        rsfields[i][63:32] = cdb_value;
                        rsfields[i][80] = 1;

                    end

                    if(!rsfields[i][79] &&
                       rsfields[i][66:64] == cdb_tag) begin

                        rsfields[i][31:0] = cdb_value;
                        rsfields[i][79] = 1;

                    end

                end

            end

            if(rsfields[0][78] &&
               rsfields[0][80] &&
               rsfields[0][79]) begin

                oprnd1 = rsfields[0][63:32];
                oprnd2 = rsfields[0][31:0];

                opcode = rsfields[0][77:73];
                rob_tag = rsfields[0][72:70];

                rsfields[0] = 0;

            end

            else if(rsfields[1][78] &&
                    rsfields[1][80] &&
                    rsfields[1][79]) begin

                oprnd1 = rsfields[1][63:32];
                oprnd2 = rsfields[1][31:0];

                opcode = rsfields[1][77:73];
                rob_tag = rsfields[1][72:70];

                rsfields[1] = 0;

            end

            else if(rsfields[2][78] &&
                    rsfields[2][80] &&
                    rsfields[2][79]) begin

                oprnd1 = rsfields[2][63:32];
                oprnd2 = rsfields[2][31:0];

                opcode = rsfields[2][77:73];
                rob_tag = rsfields[2][72:70];

                rsfields[2] = 0;

            end

            if(!rs_full) begin

                if(!rsfields[0][78]) begin

                    rsfields[0][78] = 1;

                  rsfields[0][77:73] = rsop;
                    rsfields[0][72:70] = rstag;

                    rsfields[0][69:67] = rsqj;
                    rsfields[0][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[0][63:32] = rsvj;
                        rsfields[0][80] = 1;
                    end
                    else
                        rsfields[0][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[0][31:0] = rsvk;
                        rsfields[0][79] = 1;
                    end
                    else
                        rsfields[0][79] = 0;

                end

                else if(!rsfields[1][78]) begin

                    rsfields[1][78] = 1;

                    rsfields[1][77:73] = rsop;
                    rsfields[1][72:70] = rstag;

                    rsfields[1][69:67] = rsqj;
                    rsfields[1][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[1][63:32] = rsvj;
                        rsfields[1][80] = 1;
                    end
                    else
                        rsfields[1][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[1][31:0] = rsvk;
                        rsfields[1][79] = 1;
                    end
                    else
                        rsfields[1][79] = 0;

                end

                else if(!rsfields[2][78]) begin

                    rsfields[2][78] = 1;

                    rsfields[2][77:73] = rsop;
                    rsfields[2][72:70] = rstag;

                    rsfields[2][69:67] = rsqj;
                    rsfields[2][66:64] = rsqk;

                  if(rsqj == 0) begin
                        rsfields[2][63:32] = rsvj;
                        rsfields[2][80] = 1;
                    end
                    else
                        rsfields[2][80] = 0;

                  if(rsqk == 0) begin
                        rsfields[2][31:0] = rsvk;
                        rsfields[2][79] = 1;
                    end
                    else
                        rsfields[2][79] = 0;

                end

            end

        end

    end

endmodule

//4

module reserve_station4(
    clk,
    reset,
    cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    oprnd2,
    opcode,
    rob_tag,
  rsop,rsvj,rsvk,rsqj,rsqk,rstag
);

    input clk, reset;
    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [2:0]rsqj,rsqk;
  input [31:0]rsvj,rsvk;
   input [2:0]rstag;

    output reg [31:0] oprnd1, oprnd2;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    reg [80:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            rs_full = 0;

            for(i = 0; i < 3; i = i + 1)
                rsfields[i] = 0;

        end

        else begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            if(rsfields[0][78] &&
               rsfields[1][78] &&
               rsfields[2][78])

                rs_full = 1;

            else
                rs_full = 0;

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][78]) begin

                    if(!rsfields[i][80] &&
                       rsfields[i][69:67] == cdb_tag) begin

                        rsfields[i][63:32] = cdb_value;
                        rsfields[i][80] = 1;

                    end

                    if(!rsfields[i][79] &&
                       rsfields[i][66:64] == cdb_tag) begin

                        rsfields[i][31:0] = cdb_value;
                        rsfields[i][79] = 1;

                    end

                end

            end

            if(rsfields[0][78] &&
               rsfields[0][80] &&
               rsfields[0][79]) begin

                oprnd1 = rsfields[0][63:32];
                oprnd2 = rsfields[0][31:0];

                opcode = rsfields[0][77:73];
                rob_tag = rsfields[0][72:70];

                rsfields[0] = 0;

            end

            else if(rsfields[1][78] &&
                    rsfields[1][80] &&
                    rsfields[1][79]) begin

                oprnd1 = rsfields[1][63:32];
                oprnd2 = rsfields[1][31:0];

                opcode = rsfields[1][77:73];
                rob_tag = rsfields[1][72:70];

                rsfields[1] = 0;

            end

            else if(rsfields[2][78] &&
                    rsfields[2][80] &&
                    rsfields[2][79]) begin

                oprnd1 = rsfields[2][63:32];
                oprnd2 = rsfields[2][31:0];

                opcode = rsfields[2][77:73];
                rob_tag = rsfields[2][72:70];

                rsfields[2] = 0;

            end

            if(!rs_full) begin

                if(!rsfields[0][78]) begin

                    rsfields[0][78] = 1;

                  rsfields[0][77:73] = rsop;
                    rsfields[0][72:70] = rstag;

                    rsfields[0][69:67] = rsqj;
                    rsfields[0][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[0][63:32] = rsvj;
                        rsfields[0][80] = 1;
                    end
                    else
                        rsfields[0][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[0][31:0] = rsvk;
                        rsfields[0][79] = 1;
                    end
                    else
                        rsfields[0][79] = 0;

                end

                else if(!rsfields[1][78]) begin

                    rsfields[1][78] = 1;

                    rsfields[1][77:73] = rsop;
                    rsfields[1][72:70] = rstag;

                    rsfields[1][69:67] = rsqj;
                    rsfields[1][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[1][63:32] = rsvj;
                        rsfields[1][80] = 1;
                    end
                    else
                        rsfields[1][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[1][31:0] = rsvk;
                        rsfields[1][79] = 1;
                    end
                    else
                        rsfields[1][79] = 0;

                end

                else if(!rsfields[2][78]) begin

                    rsfields[2][78] = 1;

                    rsfields[2][77:73] = rsop;
                    rsfields[2][72:70] = rstag;

                    rsfields[2][69:67] = rsqj;
                    rsfields[2][66:64] = rsqk;

                  if(rsqj == 0) begin
                        rsfields[2][63:32] = rsvj;
                        rsfields[2][80] = 1;
                    end
                    else
                        rsfields[2][80] = 0;

                  if(rsqk == 0) begin
                        rsfields[2][31:0] = rsvk;
                        rsfields[2][79] = 1;
                    end
                    else
                        rsfields[2][79] = 0;

                end

            end

        end

    end

endmodule
//5

module reserve_station5(
    clk,
    reset,
    cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    oprnd2,
    opcode,
    rob_tag,
  rsop,rsvj,rsvk,rsqj,rsqk,rstag
);

    input clk, reset;
    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [2:0]rsqj,rsqk;
  input [31:0]rsvj,rsvk;
   input [2:0]rstag;

    output reg [31:0] oprnd1, oprnd2;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    reg [80:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            rs_full = 0;

            for(i = 0; i < 3; i = i + 1)
                rsfields[i] = 0;

        end

        else begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            if(rsfields[0][78] &&
               rsfields[1][78] &&
               rsfields[2][78])

                rs_full = 1;

            else
                rs_full = 0;

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][78]) begin

                    if(!rsfields[i][80] &&
                       rsfields[i][69:67] == cdb_tag) begin

                        rsfields[i][63:32] = cdb_value;
                        rsfields[i][80] = 1;

                    end

                    if(!rsfields[i][79] &&
                       rsfields[i][66:64] == cdb_tag) begin

                        rsfields[i][31:0] = cdb_value;
                        rsfields[i][79] = 1;

                    end

                end

            end

            if(rsfields[0][78] &&
               rsfields[0][80] &&
               rsfields[0][79]) begin

                oprnd1 = rsfields[0][63:32];
                oprnd2 = rsfields[0][31:0];

                opcode = rsfields[0][77:73];
                rob_tag = rsfields[0][72:70];

                rsfields[0] = 0;

            end

            else if(rsfields[1][78] &&
                    rsfields[1][80] &&
                    rsfields[1][79]) begin

                oprnd1 = rsfields[1][63:32];
                oprnd2 = rsfields[1][31:0];

                opcode = rsfields[1][77:73];
                rob_tag = rsfields[1][72:70];

                rsfields[1] = 0;

            end

            else if(rsfields[2][78] &&
                    rsfields[2][80] &&
                    rsfields[2][79]) begin

                oprnd1 = rsfields[2][63:32];
                oprnd2 = rsfields[2][31:0];

                opcode = rsfields[2][77:73];
                rob_tag = rsfields[2][72:70];

                rsfields[2] = 0;

            end

            if(!rs_full) begin

                if(!rsfields[0][78]) begin

                    rsfields[0][78] = 1;

                  rsfields[0][77:73] = rsop;
                    rsfields[0][72:70] = rstag;

                    rsfields[0][69:67] = rsqj;
                    rsfields[0][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[0][63:32] = rsvj;
                        rsfields[0][80] = 1;
                    end
                    else
                        rsfields[0][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[0][31:0] = rsvk;
                        rsfields[0][79] = 1;
                    end
                    else
                        rsfields[0][79] = 0;

                end

                else if(!rsfields[1][78]) begin

                    rsfields[1][78] = 1;

                    rsfields[1][77:73] = rsop;
                    rsfields[1][72:70] = rstag;

                    rsfields[1][69:67] = rsqj;
                    rsfields[1][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[1][63:32] = rsvj;
                        rsfields[1][80] = 1;
                    end
                    else
                        rsfields[1][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[1][31:0] = rsvk;
                        rsfields[1][79] = 1;
                    end
                    else
                        rsfields[1][79] = 0;

                end

                else if(!rsfields[2][78]) begin

                    rsfields[2][78] = 1;

                    rsfields[2][77:73] = rsop;
                    rsfields[2][72:70] = rstag;

                    rsfields[2][69:67] = rsqj;
                    rsfields[2][66:64] = rsqk;

                  if(rsqj == 0) begin
                        rsfields[2][63:32] = rsvj;
                        rsfields[2][80] = 1;
                    end
                    else
                        rsfields[2][80] = 0;

                  if(rsqk == 0) begin
                        rsfields[2][31:0] = rsvk;
                        rsfields[2][79] = 1;
                    end
                    else
                        rsfields[2][79] = 0;

                end

            end

        end

    end

endmodule

//6


module reserve_station6(
    clk,
    reset,
    cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    oprnd2,
    opcode,
    rob_tag,
  rsop,rsvj,rsvk,rsqj,rsqk,rstag
);

    input clk, reset;
    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [2:0]rsqj,rsqk;
  input [31:0]rsvj,rsvk;
   input [2:0]rstag;

    output reg [31:0] oprnd1, oprnd2;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    reg [80:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            rs_full = 0;

            for(i = 0; i < 3; i = i + 1)
                rsfields[i] = 0;

        end

        else begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            if(rsfields[0][78] &&
               rsfields[1][78] &&
               rsfields[2][78])

                rs_full = 1;

            else
                rs_full = 0;

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][78]) begin

                    if(!rsfields[i][80] &&
                       rsfields[i][69:67] == cdb_tag) begin

                        rsfields[i][63:32] = cdb_value;
                        rsfields[i][80] = 1;

                    end

                    if(!rsfields[i][79] &&
                       rsfields[i][66:64] == cdb_tag) begin

                        rsfields[i][31:0] = cdb_value;
                        rsfields[i][79] = 1;

                    end

                end

            end

            if(rsfields[0][78] &&
               rsfields[0][80] &&
               rsfields[0][79]) begin

                oprnd1 = rsfields[0][63:32];
                oprnd2 = rsfields[0][31:0];

                opcode = rsfields[0][77:73];
                rob_tag = rsfields[0][72:70];

                rsfields[0] = 0;

            end

            else if(rsfields[1][78] &&
                    rsfields[1][80] &&
                    rsfields[1][79]) begin

                oprnd1 = rsfields[1][63:32];
                oprnd2 = rsfields[1][31:0];

                opcode = rsfields[1][77:73];
                rob_tag = rsfields[1][72:70];

                rsfields[1] = 0;

            end

            else if(rsfields[2][78] &&
                    rsfields[2][80] &&
                    rsfields[2][79]) begin

                oprnd1 = rsfields[2][63:32];
                oprnd2 = rsfields[2][31:0];

                opcode = rsfields[2][77:73];
                rob_tag = rsfields[2][72:70];

                rsfields[2] = 0;

            end

            if(!rs_full) begin

                if(!rsfields[0][78]) begin

                    rsfields[0][78] = 1;

                  rsfields[0][77:73] = rsop;
                    rsfields[0][72:70] = rstag;

                    rsfields[0][69:67] = rsqj;
                    rsfields[0][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[0][63:32] = rsvj;
                        rsfields[0][80] = 1;
                    end
                    else
                        rsfields[0][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[0][31:0] = rsvk;
                        rsfields[0][79] = 1;
                    end
                    else
                        rsfields[0][79] = 0;

                end

                else if(!rsfields[1][78]) begin

                    rsfields[1][78] = 1;

                    rsfields[1][77:73] = rsop;
                    rsfields[1][72:70] = rstag;

                    rsfields[1][69:67] = rsqj;
                    rsfields[1][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[1][63:32] = rsvj;
                        rsfields[1][80] = 1;
                    end
                    else
                        rsfields[1][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[1][31:0] = rsvk;
                        rsfields[1][79] = 1;
                    end
                    else
                        rsfields[1][79] = 0;

                end

                else if(!rsfields[2][78]) begin

                    rsfields[2][78] = 1;

                    rsfields[2][77:73] = rsop;
                    rsfields[2][72:70] = rstag;

                    rsfields[2][69:67] = rsqj;
                    rsfields[2][66:64] = rsqk;

                  if(rsqj == 0) begin
                        rsfields[2][63:32] = rsvj;
                        rsfields[2][80] = 1;
                    end
                    else
                        rsfields[2][80] = 0;

                  if(rsqk == 0) begin
                        rsfields[2][31:0] = rsvk;
                        rsfields[2][79] = 1;
                    end
                    else
                        rsfields[2][79] = 0;

                end

            end

        end

    end

endmodule
//7


module reserve_station7(
    clk,
    reset,
    cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    oprnd2,
    opcode,
    rob_tag,
  rsop,rsvj,rsvk,rsqj,rsqk,rstag
);

    input clk, reset;
    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [2:0]rsqj,rsqk;
  input [31:0]rsvj,rsvk;
   input [2:0]rstag;

    output reg [31:0] oprnd1, oprnd2;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    reg [80:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            rs_full = 0;

            for(i = 0; i < 3; i = i + 1)
                rsfields[i] = 0;

        end

        else begin

            oprnd1 = 0;
            oprnd2 = 0;
            opcode = 0;
            rob_tag = 0;

            if(rsfields[0][78] &&
               rsfields[1][78] &&
               rsfields[2][78])

                rs_full = 1;

            else
                rs_full = 0;

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][78]) begin

                    if(!rsfields[i][80] &&
                       rsfields[i][69:67] == cdb_tag) begin

                        rsfields[i][63:32] = cdb_value;
                        rsfields[i][80] = 1;

                    end

                    if(!rsfields[i][79] &&
                       rsfields[i][66:64] == cdb_tag) begin

                        rsfields[i][31:0] = cdb_value;
                        rsfields[i][79] = 1;

                    end

                end

            end

            if(rsfields[0][78] &&
               rsfields[0][80] &&
               rsfields[0][79]) begin

                oprnd1 = rsfields[0][63:32];
                oprnd2 = rsfields[0][31:0];

                opcode = rsfields[0][77:73];
                rob_tag = rsfields[0][72:70];

                rsfields[0] = 0;

            end

            else if(rsfields[1][78] &&
                    rsfields[1][80] &&
                    rsfields[1][79]) begin

                oprnd1 = rsfields[1][63:32];
                oprnd2 = rsfields[1][31:0];

                opcode = rsfields[1][77:73];
                rob_tag = rsfields[1][72:70];

                rsfields[1] = 0;

            end

            else if(rsfields[2][78] &&
                    rsfields[2][80] &&
                    rsfields[2][79]) begin

                oprnd1 = rsfields[2][63:32];
                oprnd2 = rsfields[2][31:0];

                opcode = rsfields[2][77:73];
                rob_tag = rsfields[2][72:70];

                rsfields[2] = 0;

            end

            if(!rs_full) begin

                if(!rsfields[0][78]) begin

                    rsfields[0][78] = 1;

                  rsfields[0][77:73] = rsop;
                    rsfields[0][72:70] = rstag;

                    rsfields[0][69:67] = rsqj;
                    rsfields[0][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[0][63:32] = rsvj;
                        rsfields[0][80] = 1;
                    end
                    else
                        rsfields[0][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[0][31:0] = rsvk;
                        rsfields[0][79] = 1;
                    end
                    else
                        rsfields[0][79] = 0;

                end

                else if(!rsfields[1][78]) begin

                    rsfields[1][78] = 1;

                    rsfields[1][77:73] = rsop;
                    rsfields[1][72:70] = rstag;

                    rsfields[1][69:67] = rsqj;
                    rsfields[1][66:64] = rsqk;

                    if(rsqj == 0) begin
                        rsfields[1][63:32] = rsvj;
                        rsfields[1][80] = 1;
                    end
                    else
                        rsfields[1][80] = 0;

                    if(rsqk == 0) begin
                        rsfields[1][31:0] = rsvk;
                        rsfields[1][79] = 1;
                    end
                    else
                        rsfields[1][79] = 0;

                end

                else if(!rsfields[2][78]) begin

                    rsfields[2][78] = 1;

                    rsfields[2][77:73] = rsop;
                    rsfields[2][72:70] = rstag;

                    rsfields[2][69:67] = rsqj;
                    rsfields[2][66:64] = rsqk;

                  if(rsqj == 0) begin
                        rsfields[2][63:32] = rsvj;
                        rsfields[2][80] = 1;
                    end
                    else
                        rsfields[2][80] = 0;

                  if(rsqk == 0) begin
                        rsfields[2][31:0] = rsvk;
                        rsfields[2][79] = 1;
                    end
                    else
                        rsfields[2][79] = 0;

                end

            end

        end

    end

endmodule

//8

module reserve_station8(
    clk,
    reset,
      cdb_tag,
    cdb_value,
    rs_full,
    oprnd1,
    opcode,
rsqj,rsvj,rstag,rsop,
    rob_tag
);

    input clk, reset;



    input [2:0] cdb_tag;
    input [31:0] cdb_value;
  input [4:0]rsop;
  input [31:0]rsvj;
  input [2:0]rsqj;
   input [2:0]rstag;

    output reg [31:0] oprnd1;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;

    integer i;

    // ----------------------------------------------------------------
    // rsfields format
    //
    // [46]     -> operand ready
    // [45]     -> busy
    // [44:40]  -> opcode
    // [39:37]  -> rob_tag
    // [36:34]  -> qj
    // [31:0]   -> vj
    // ----------------------------------------------------------------

    reg [46:0] rsfields [2:0];

    always @(posedge clk) begin

        if(reset) begin

            oprnd1 <= 0;
            opcode <= 0;
            rob_tag <= 0;

            rs_full <= 0;

            for(i = 0; i < 3; i = i + 1)
                rsfields[i] <= 0;

        end

        else begin

            oprnd1 <= 0;
            opcode <= 0;
            rob_tag <= 0;

            // --------------------------------------------------------
            // Full check
            // --------------------------------------------------------

            if(rsfields[0][45] &&
               rsfields[1][45] &&
               rsfields[2][45])

                rs_full <= 1;

            else
                rs_full <= 0;

            // --------------------------------------------------------
            // CDB snooping
            // --------------------------------------------------------

            for(i = 0; i < 3; i = i + 1) begin

                if(rsfields[i][45]) begin

                    if(!rsfields[i][46] &&
                       rsfields[i][36:34] == cdb_tag) begin

                        rsfields[i][31:0] <= cdb_value;
                        rsfields[i][46] <= 1;

                    end

                end

            end

            // --------------------------------------------------------
            // Issue logic
            // --------------------------------------------------------

            if(rsfields[0][45] &&
               rsfields[0][46]) begin

                oprnd1 <= rsfields[0][31:0];

                opcode <= rsfields[0][44:40];
                rob_tag <= rsfields[0][39:37];

                rsfields[0] <= 0;

            end

            else if(rsfields[1][45] &&
                    rsfields[1][46]) begin

                oprnd1 <= rsfields[1][31:0];

                opcode <= rsfields[1][44:40];
                rob_tag <= rsfields[1][39:37];

                rsfields[1] <= 0;

            end

            else if(rsfields[2][45] &&
                    rsfields[2][46]) begin

                oprnd1 <= rsfields[2][31:0];

                opcode <= rsfields[2][44:40];
                rob_tag <= rsfields[2][39:37];

                rsfields[2] <= 0;

            end

            // --------------------------------------------------------
            // Dispatch logic
            // --------------------------------------------------------

            if(!rs_full) begin

                if(!rsfields[0][45]) begin

                    rsfields[0][45] <= 1;

                  rsfields[0][44:40] <= rsop;
                    rsfields[0][39:37] <= rstag;

                    rsfields[0][36:34] <= rsqj;

                  if(rsqj == 0) begin

                        rsfields[0][31:0] <= rsvj;
                        rsfields[0][46] <= 1;

                    end

                    else

                        rsfields[0][46] <= 0;

                end

                else if(!rsfields[1][45]) begin

                    rsfields[1][45] <= 1;

                    rsfields[1][44:40] <= rsop;
                    rsfields[1][39:37] <= rstag;

                    rsfields[1][36:34] <= rsqj;

                    if(rsqj == 0) begin

                        rsfields[1][31:0] <= rsvj;
                        rsfields[1][46] <= 1;

                    end

                    else

                        rsfields[1][46] <= 0;

                end

                else if(!rsfields[2][45]) begin

                    rsfields[2][45] <= 1;

                    rsfields[2][44:40] <= rsop;
                  rsfields[2][39:37] <= rstag;

                    rsfields[2][36:34] <= rsqj;

                    if(rsqj == 0) begin

                        rsfields[2][31:0] <= rsvj;
                        rsfields[2][46] <= 1;

                    end

                    else

                        rsfields[2][46] <= 0;

                end

            end

        end

    end

endmodule
