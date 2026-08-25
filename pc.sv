module pc(
  input logic clk,rst_n,
  input logic [31:0]pc_next,
  output logic [31:0]pc
);
  
  always_ff@(posedge clk,negedge rst_n) begin
    if(!rst_n) pc<=32'h00000000;
    else pc<=pc_next;
  end
  
endmodule


