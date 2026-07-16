module top(clk,reset);
input clk,reset;
  // Fetch stage
  //PC op
  wire [7:0]instr_address;
  //Branch pred op
  wire prediction,flush;
  wire [7:0]flush_address,label;
  //IM output
  wire [31:0]instruction;
  //IF-ID op
  wire [31:0]instr;
 //ID op
  wire [4:0]opcode;
  wire [3:0]rd,rs1,rs2;
  wire [7:0]label1;
  wire [7:0]ls_address;
  // rsi op
  wire [2:0]qj,qk;
  // SH or Issue hazard check op
  wire rsi_en,rs_en,RegRead,stall;
  wire [4:0]send_opcode;
  wire [7:0]send_dest;
  wire [2:0]send_tag;
  wire [3:0]send_rd;
  //Regfile op
  wire [31:0] op1,op2;
  //RS control op
  wire [3:0]funit;
  wire [8:1]rsfull;
// RS output
  wire [31:0]fu_opr1[8:1];
  wire [31:0]fu_opr2[8:1];
  wire [4:0]fu_opcode[8:1];
  wire [2:0] fu_tag[8:1];
  wire [8:1] rsf ;
  //FU op
  wire [34:0]fu_op [8:1];
  wire [8:0]req;
//Arbiter op
  wire [8:0]grant;
  wire  [34:0]cdb_w;
  //CDB op
  wire [2:0]cdb_tag;
  wire [31:0]cdb_value;
// Data mem op
  wire [34:0]mem_value ;
//ROB op
  wire [2:0]rob_tag_s;
  wire rob_full;
  wire Regwrite,MemRead,MemWrite;
  wire [31:0]value;
  wire [7:0] datamem_address;
  wire [3:0] rw;
  wire [31:0]rf_wb;
  wire actual_taken;
  wire [2:0]mem_rob_tag;
  wire [2:0]rstag[8:1];
  wire [4:0]rsop[8:1];
  wire [31:0]rsvj[8:1];
  wire [31:0]rsvk[8:1];
  wire [2:0]rsqj[8:1];
  wire [2:0]rsqk[8:1];
 
 
 //Fetch stage
 //PC
  pc pcounter(.clk(clk),.prediction(prediction),.reset(reset),.flush(flush),.stall(stall),.label(label),.flush_address(flush_address),.address(instr_address));
  //Branch predictor
  branch_predictor bp(.clk(clk),.reset(reset),.actual_taken(actual_taken),.instruction(instruction),.flush(flush),.label(label),.flush_address(flush_address),.prediction(prediction),.address(instr_address));
  //Insruction memory
  instruction_memory im(.clk(clk),.address(instr_address),.instruction(instruction));
  //IF ID Register
   if_id ifid(.clk(clk),.reset(reset),.instr_in(instruction),.instr_out(instr),.flush(flush),.stall(stall));
 
  //Decode and issue stage
 
 // ID
  instruction_decoder id(.instruction(instr),.address(ls_address),.label(label1),.rd(rd),.rs1(rs1),.rs2(rs2),.opcode(opcode));
 //SH check unit
  sh_check  shc(.clk(clk),.reset(reset),.rd_in(rd),.address(ls_address),.rob_tag(rob_tag_s),.opcode(opcode),.f_unit(funit),.rs_full(rsfull),.rob_full(rob_full),.rsi_en(rsi_en),.rs_en(rs_en),.RegRead(RegRead),.stall(stall),.write_opcode(send_opcode),.dest(send_dest),.tag_out(send_tag),.rd_out(send_rd));
 //RSI
  rsi rsi1(.clk(clk),.reset(reset),.rsi_en(rsi_en),.update(RegWrite),.rup(rw),.rob_tag(send_tag),.rd(send_rd),.rs1(rs1),.rs2(rs2),.q_j(qj),.q_k(qk));
  //RS Control
  rs_control  rsc(.rsc_en(rs_en),.clk(clk),.reset(reset),.opcode(send_opcode),.rob_tag(send_tag),.q_j(qj),.q_k(qk),.v_j(op1),.v_k(op2),.rs_full_in(rsf),.rsfull(rsfull),.funit(funit),.rs_opcode(rsop),.rs_qj(rsqj),.rs_qk(rsqk),.rs_vj(rsvj),.rs_vk(rsvk),.rs_robtag(rstag));
  //Regfile
  regfile  rf(.clk(clk),.reset(reset),.RegWrite(RegWrite),.rd(rw),.value(rf_wb),.rs1(rs1),.rs2(rs2),.op1(op1),.op2(op2));
 
  //RS and Funit stage
 
  // Adder
  reserve_station1  rss1(.clk(clk),.reset(reset),.rsop(rsop[1]),.rstag(rstag[1]),.rsqj(rsqj[1]),.rsqk(rsqk[1]),.rsvj(rsvj[1]),.rsvk(rsvk[1]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[1]),.oprnd1(fu_opr1[1]),.oprnd2(fu_opr2[1]),.opcode(fu_opcode[1]),.rob_tag(fu_tag[1]));
  parallel_adder_32bit adder(.A(fu_opr1[1]),.B(fu_opr2[1]),.Cin(1'b0),.rob_tag(fu_tag[1]),.req(req[0]),.cdb_data(fu_op[1]));
 
  //OR
  reserve_station3  rss3(.clk(clk),.reset(reset),.rsop(rsop[3]),.rstag(rstag[3]),.rsqj(rsqj[3]),.rsqk(rsqk[3]),.rsvj(rsvj[3]),.rsvk(rsvk[3]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[3]),.oprnd1(fu_opr1[3]),.oprnd2(fu_opr2[3]),.opcode(fu_opcode[3]),.rob_tag(fu_tag[3]));
  or_gate_32bit orgy(.A(fu_opr1[3]),.valid(1'b1),.B(fu_opr2[3]),.rob_tag(fu_tag[3]),.req(req[2]),.Y(fu_op[3]));
 
  //NOT
  reserve_station4  rss4(.clk(clk),.reset(reset),.rsop(rsop[4]),.rstag(rstag[4]),.rsqj(rsqj[4]),.rsqk(rsqk[4]),.rsvj(rsvj[4]),.rsvk(rsvk[4]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[4]),.oprnd1(fu_opr1[4]),.oprnd2(fu_opr2[4]),.opcode(fu_opcode[4]),.rob_tag(fu_tag[4]));
  not_gate_32bit ngl(.A(fu_opr1[4]),.rob_tag(fu_tag[4]),.done(1'b1),.req(req[3]),.Y(fu_op[4]));
 
  //SUB
  reserve_station2  rss2(.clk(clk),.reset(reset),.rsop(rsop[2]),.rstag(rstag[2]),.rsqj(rsqj[2]),.rsqk(rsqk[2]),.rsvj(rsvj[2]),.rsvk(rsvk[2]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[2]),.oprnd1(fu_opr1[2]),.oprnd2(fu_opr2[2]),.opcode(fu_opcode[2]),.rob_tag(fu_tag[2]));
  subtractor_32bit sub5(.a(fu_opr1[2]),.b(fu_opr2[2]),.rob_tag(fu_tag[2]),.done(1'b1),.req(req[1]),.diff(fu_op[2]));
 
  //XOR
  reserve_station5  rss5(.clk(clk),.reset(reset),.rsop(rsop[5]),.rstag(rstag[5]),.rsqj(rsqj[5]),.rsqk(rsqk[5]),.rsvj(rsvj[5]),.rsvk(rsvk[5]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[5]),.oprnd1(fu_opr1[5]),.oprnd2(fu_opr2[5]),.opcode(fu_opcode[5]),.rob_tag(fu_tag[5]));
  xor_32bit  xort(.a(fu_opr1[5]),.b(fu_opr2[5]),.rob_tag(fu_tag[5]),.done(1'b1),.req(req[4]),.y(fu_op[5]));
 
  //CMP
  reserve_station6  rss6(.clk(clk),.reset(reset),.rsop(rsop[6]),.rstag(rstag[6]),.rsqj(rsqj[6]),.rsqk(rsqk[6]),.rsvj(rsvj[6]),.rsvk(rsvk[6]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[6]),.oprnd1(fu_opr1[6]),.oprnd2(fu_opr2[6]),.opcode(fu_opcode[6]),.rob_tag(fu_tag[6]));
  comparator cmps(.a(fu_opr1[6]),.b(fu_opr2[6]),.rob_tag(fu_tag[6]),.done(1'b1),.req(req[5]),.y(fu_op[6]));
 
  //AND
  reserve_station7  rss7(.clk(clk),.reset(reset),.rsop(rsop[7]),.rstag(rstag[7]),.rsqj(rsqj[7]),.rsqk(rsqk[7]),.rsvj(rsvj[7]),.rsvk(rsvk[7]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[7]),.oprnd1(fu_opr1[7]),.oprnd2(fu_opr2[7]),.opcode(fu_opcode[7]),.rob_tag(fu_tag[7]));
  and_32bit andu(.a(fu_opr1[7]),.b(fu_opr2[7]),.rob_tag(fu_tag[7]),.done(1'b1),.req(req[6]),.y(fu_op[7]));
 //
    /*input clk, reset;

    input rs_entries rs_0;

    input [2:0] cdb_tag;
    input [31:0] cdb_value;

    output reg [31:0] oprnd1;
    output reg [4:0] opcode;
    output reg [2:0] rob_tag;

    output reg rs_full;*/

  //Branches BNE and BEQ
  reserve_station8  rss8(.clk(clk),.reset(reset),.rsop(rsop[8]),.rsqj(rsqj[8]),.rsvj(rsvj[8]),.rstag(rstag[8]),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.rs_full(rsf[8]),.oprnd1(fu_opr1[8]),.opcode(fu_opcode[8]),.rob_tag(fu_tag[8]));
  branch_unit bc(.e(fu_opr1[1]),.opcode(fu_opcode[8]),.done(1'b1),.branch(fu_op[8]),.rob_tag(fu_tag[8]),.req(req[7]));
 
  // Arbiter and CDB
 
 
 
  round_robin_cdb_arbiter_9  madesh(.clk(clk),.reset(reset),.req(req),.fu1_data(fu_op[1]),.fu2_data(fu_op[2]),.fu3_data(fu_op[3]),.fu4_data(fu_op[4]),.fu5_data(fu_op[5]),.fu6_data(fu_op[6]),.fu7_data(fu_op[7]),.fu8_data(fu_op[8]),.mem_data(mem_value),.grant(grant),.cdb_out(cdb_w));
 
  cdb bcd(.value(cdb_w),.cdb_tag(cdb_tag),.cdb_value(cdb_value));
 
  // Data memory
 
  data_memory dmme(.clk(clk),.MemRead(MemRead),.MemWrite(MemWrite),.read_data(mem_value),.address(datamem_address),.rob_tag_r(mem_rob_tag),.read_data_ip(value));
 
  //ROB
 
  rob  nigga(.clk(clk),.reset(reset),.dest(send_dest),.opcode(send_opcode),.rob_tag(rob_tag_s),.rob_full(rob_full),.RegWrite(RegWrite),.MemRead(MemRead),.MemWrite(MemWrite),.value(value),.datamem_address(datamem_address),.cdb_tag(cdb_tag),.cdb_value(cdb_value),.actual_taken(actual_taken),.flush(flush),.mem_rob_tag(mem_rob_tag),.writeback_reg(rw),.writeback_value(rf_wb));  
 
 
 
endmodule
