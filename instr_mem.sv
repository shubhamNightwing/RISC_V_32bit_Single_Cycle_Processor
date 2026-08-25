module instr_mem(
  input logic [31:0]pc,
  output logic [31:0]instruction
);
  
  logic [31:0]mem[255:0];
  logic [7:0]index;
  logic [31:0]addr_divide4;
  
  assign addr_divide4=pc>>2;
  assign index=addr_divide4[7:0];
  
  always_comb begin
    instruction=mem[index];
  end
  
  initial begin
    $readmemh("instruction.hex",mem);
  end
  
// register type instruction
  
// 00A00093 ADDI x1,x0,10
// 00300113 ADDI x2,x0,5
// 002081B3 ADD x3,x1,x2
// 40208233 SUB x4,x1,x2
// 0020F2B3 AND x5,x1,x2
// 0020E333 OR x6,x1,x2
// 0020C3B3 XOR x7,x1,x2
// 00112433 SLTU x8,x2,x1
  
// immediate type instruction
  
// 06400093 ADDI x1,x0,100
// 02A00113 ADDI x2,x0,42
// 0020A023 SW x2,0(x1)
// 0000A183 LW x3,0(x1) 
  
// branch instruction
  
// 00A00093 ADDI x1,x0,10
// 00A00113 ADDI x2,x0,10
// 00208463 BEQ x1,x2,8
// 06400193 ADDI x3,x0,100
// 03200193 ADDI x3,x0,50

// JAL instruction  
// 008002EF JAL x8,5
// 06400093 ADDI x1,x0,100
// 02A00113 ADDI x2,x0,42
  
// JALR 
// 01400093 ADDI x1,x0,20 
// 000082E7 JALR x5,0(X1)
// 00A00113 ADDI x2,x0,10
// 06400193 ADDI x3,x0,50
// 03200213 ADDI x4,x0,50
// 03200293 ADDI x5,x0,50
  
// LUI  
// 123450B7 LUI x1, 0x12345
 
endmodule