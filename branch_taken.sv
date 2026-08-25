module branch_taken(
  input logic zero_flag,
  input logic [1:0]PCSrc,
  output logic [1:0]pc_sel
);
  
  always_comb begin
    if(PCSrc==2'b01) begin
      if(zero_flag) pc_sel=2'b01;
      else pc_sel=2'b00;
    end
    else pc_sel=PCSrc;
  end
  
  
endmodule