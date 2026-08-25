// Code your design here
// Code your design here
`timescale 1ns/1ps

module risc_v_cpu(
 input logic clk,
 input logic rst_n
);
  
  logic [31:0]pc_next,pc,instruction;
  logic valid,RegWrite,ALUSrc,MemWrite,MemRead;
  logic [1:0]WBSelect,PCSrc,pc_sel;
  logic [2:0]ImmSel;
  logic [3:0]ALUControl;
  logic [31:0]write_data,read_data1,read_data2,out_data2,result,read_data;
  logic [31:0]immediate;
  
  logic [31:0]pc_plus4;
  logic [31:0]branch_target;
  logic [31:0]jal_target;
  logic [31:0]jalr_target;
  
  // flags    
  logic Z,N,C,V;
  
  pc mod1(.clk(clk),.rst_n(rst_n),.pc_next(pc_next),.pc(pc));
  
  
  instr_mem mod2(.pc(pc),.instruction(instruction));
  
  instruction_decoder mod3(.instruction(instruction),.valid(valid),.RegWrite(RegWrite),.ALUSrc(ALUSrc),.MemWrite(MemWrite),.MemRead(MemRead),.WBSelect(WBSelect),.ImmSel(ImmSel),.PCSrc(PCSrc),.ALUControl(ALUControl));
  
  register_file mod4(.clk(clk),.RegWrite(RegWrite),.write_data(write_data),.rd(instruction[11:7]),.rs1(instruction[19:15]),.rs2(instruction[24:20]),.read_data1(read_data1),.read_data2(read_data2));
  
  immediate_generator mod5(.ImmSel(ImmSel),.instruction(instruction),.immediate(immediate));
  
  ALUSrcMux mod6(.ALUSrc(ALUSrc),.read_data2(read_data2),.immediate(immediate),.out_data2(out_data2));
  
  alu mod7(.A(read_data1),.B(out_data2),.alu_control(ALUControl),.result(result),.Z(Z),.N(N),.C(C),.V(V));
  
  data_mem mod8(.clk(clk),.MemRead(MemRead),.MemWrite(MemWrite),.address(result),.write_data(read_data2),.read_data(read_data));
  
  wb_mux mod9(
    .alu_result(result),
    .memory_data(read_data),
    .pc_plus4(pc_plus4),
    .immediate(immediate),
    .wb_select(WBSelect),
    .write_data(write_data)
);
  
  branch_taken mod10(
    .zero_flag(Z),
    .PCSrc(PCSrc),
    .pc_sel(pc_sel)
  );
  
  pc_target mod11(
    .pc(pc),
    .read_data1(read_data1),
    .immediate(immediate),
    .pc_plus4(pc_plus4),
    .branch_target(branch_target),
    .jal_target(jal_target),
    .jalr_target(jalr_target)
);
  
  pc_mux mod12(  .pc_plus4(pc_plus4),.branch_target(branch_target),.jal_target(jal_target),.jalr_target(jalr_target),
    .pc_sel(pc_sel),
    .pc_next(pc_next)
  );
  
  
 
endmodule