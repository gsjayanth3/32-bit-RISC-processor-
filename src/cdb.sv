//CDB

//Common Data Bus

module cdb(
  input [34:0] value,
  output  [2:0] cdb_tag,
output [31:0]cdb_value);

      assign  cdb_tag  = value[34:32];
     assign  cdb_value = value[31:0];


endmodule
