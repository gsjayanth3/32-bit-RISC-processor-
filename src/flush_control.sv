module flush_control(
    input clk,
    input reset,
    input [31:0] instruction,
    input [7:0] address,
    input prediction,
    input actual_taken,
    input branch_valid, //Comes from the branch unit , in the ordr of rob , only this will activate flush control at the moment
    output reg flush,
    output reg [7:0] flush_address
);

    always_ff @(posedge clk) begin
        
        if (instruction[31]==1'b1) begin //stores the addresss of the instr before the branch occurs so that it can be flushed if the prediction is wrong
            flush_address <= address-1;
        end
        if (branch_valid) begin
        if(instruction[31]==1'b0) begin
            flush <= 1'b0;
        end
        else if(reset) begin
            flush <= 1'b0;
            flush_address <= 8'b0;
        end
        else begin
            if(prediction != actual_taken) begin
                flush <= 1'b1;
            end
            else begin
                flush <= 1'b0;
            end
        end
        end
        else begin
            flush <= 1'b0;
            flush_address <= 8'b0;
        end
    end

endmodule