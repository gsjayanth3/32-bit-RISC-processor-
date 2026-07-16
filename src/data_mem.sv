//Data memory

module data_memory(
    input MemRead,
    input MemWrite,
    input clk,
    input [7:0] address,
    input [2:0] rob_tag_r,
input [31:0] read_data_ip,

    output reg [34:0] read_data
);

    reg [31:0] mem [0:255];

    initial
      $readmemb("sample_data.mem", mem);

    // Store operation
    always @(posedge clk)
    begin
if(MemWrite)
mem[address] = read_data_ip;
          end

    // Read operation
    always @(*)
    begin
        if (MemRead)
            read_data = {rob_tag_r, mem[address]};
        else
            read_data = 35'b0;

end
endmodule
