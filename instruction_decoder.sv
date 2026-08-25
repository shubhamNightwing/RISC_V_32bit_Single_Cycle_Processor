module instruction_decoder(
  input logic [31:0] instruction,
  output logic RegWrite,
  output logic ALUSrc,
  output logic [1:0] WBSelect,
  output logic MemWrite,
  output logic MemRead,
  output logic [2:0]ImmSel,
  output logic [3:0]ALUControl,
  output logic [1:0] PCSrc,
  output logic valid
);
  
  logic [6:0] OPCode;
  logic [2:0] funct3;
  logic [6:0] funct7;
  
  assign OPCode=instruction[6:0];
  assign funct3=instruction[14:12];
  assign funct7=instruction[31:25];
  
//  {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,Immsel,ALUControl,PCSrc};
  
  always_comb begin
    {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0000_00_0;
    
    case (OPCode)
      7'b0110011: begin
        case (funct3)
           3'b000: begin 
             if(funct7==7'b0000000) {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_00_0_0_000_0000_00_1; // ADD
             else if(funct7==7'b0100000) {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_00_0_0_000_0001_00_1;//SUB
             else {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0000_00_0;
           end
          3'b111 : {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_00_0_0_000_0010_00_1 ; // AND
          3'b110 : {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_00_0_0_000_0011_00_1 ; // OR
          3'b100 : {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_00_0_0_000_0100_00_1 ; // XOR
          3'b010 : {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_00_0_0_000_1000_00_1 ; // SLT
          default : {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0000_00_0;
        endcase
      end
      7'b0010011: begin
        case (funct3)
          3'b000: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_1_00_0_0_001_0000_00_1 ;
          default: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0001_00_0 ;
        endcase
      end
      7'b0000011: begin
        case (funct3) 
          3'b010:  {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_1_01_0_1_001_0000_00_1 ;
          default: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0000_00_0 ;    
        endcase
      end
      7'b0100011: begin 
        case (funct3) 
          3'b010:  {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_1_00_1_0_010_0000_00_1 ;
          default: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0000_00_0 ;    
        endcase
      end
      7'b1100011: begin
        case (funct3)
          3'b000:  {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_011_0001_00_1 ;
          default: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0000_00_0 ;  
    endcase
      end
      7'b1101111: begin
        {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_10_0_0_101_0000_10_1 ;
      end
      7'b1100111: begin
        case (funct3)
          3'b000: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_10_0_0_001_0000_11_1 ;
          default: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0001_00_0 ;
        endcase
      end
      7'b0110111: begin
        {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b1_0_11_0_0_100_0000_00_1 ;
      end
      default: {RegWrite,ALUSrc,WBSelect,MemWrite,MemRead,ImmSel,ALUControl,PCSrc,valid}=16'b0_0_00_0_0_000_0000_00_0 ;
    endcase
  end
endmodule