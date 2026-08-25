module pc_target(
  input logic [31:0]pc,
  input logic [31:0]read_data1,
  input logic [31:0]immediate,
  output logic [31:0]pc_plus4,
  output logic [31:0]branch_target,
  output logic [31:0]jal_target,
  output logic [31:0]jalr_target
);
  
  assign pc_plus4=pc+32'h00000004;
  assign branch_target=pc+immediate;
  assign jal_target=pc+immediate;
  assign jalr_target=(read_data1+immediate)&(32'hFFFFFFFE);
  
endmodule