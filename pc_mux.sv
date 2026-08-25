module pc_mux(
  input logic [31:0] pc_plus4,branch_target,jal_target,jalr_target,
  input logic [1:0] pc_sel,
  output logic [31:0] pc_next
);
  
  always_comb begin
    case(pc_sel)
      2'b00: pc_next=pc_plus4;
      2'b01: pc_next= branch_target;
      2'b10: pc_next= jal_target;
      2'b11: pc_next= jalr_target;
      default: pc_next = 32'hxxxxxxxx;
    endcase
  end
  
endmodule