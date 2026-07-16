//Branch predictor

module branch_predictor(
    input clk,
    input reset,
    input actual_taken,
    input [31:0] instruction,
    output reg prediction,
    output [7:0] label
);

    reg [1:0] prediction_state;

    assign label = instruction[26:19];

    always_comb begin 
            if(instruction[31]==1'b0) begin
                prediction = 1'b0;
            end
        
            else begin if(prediction_state == 2'b00 ||
                   prediction_state == 2'b01) begin

                    prediction = 1'b1;
               
                end

              else if (prediction_state == 2'b10 ||
                   prediction_state == 2'b11) begin
                    prediction = 1'b0;
                end
              else  begin
                prediction = 1'b0;
                end
            end
    end

    always_ff @(posedge clk) begin

        if(reset) begin
            prediction_state <= 2'b00;
        end

        else begin

        


            if(instruction[31]) begin

                case(prediction_state)

                    2'b00 :
                        prediction_state = (actual_taken) ? 2'b00 : 2'b01;

                    2'b01 :
                      prediction_state = (actual_taken) ? 2'b01 : 2'b10;

                    2'b10 :
                      prediction_state = (actual_taken) ? 2'b11 : 2'b10;

                    2'b11 :
                      prediction_state = (actual_taken) ? 2'b00 : 2'b11;

                    default :
                        prediction_state <= 2'b00;

                endcase

                
            end
        end
    end
   

endmodule

