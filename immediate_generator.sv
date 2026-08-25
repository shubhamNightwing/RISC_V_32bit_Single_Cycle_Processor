module immediate_generator(
  input logic [31:0]instruction,
  input logic [2:0]ImmSel,
  output logic [31:0]immediate 
);
  
  always_comb begin
    case (ImmSel)
      3'b001: immediate={{20{instruction[31]}},instruction[31:20]}; // i type
      3'b010: immediate={{20{instruction[31]}},instruction[31:25], instruction[11:7]}; // s type
      3'b011: immediate={{19{instruction[31]}},instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0}; // B type
      3'b100: immediate={instruction[31:12], 12'b0}; // u type
      3'b101: immediate={{11{instruction[31]}},instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1'b0}; // j type
      default : immediate=32'h00000000;
    endcase
  end
  
endmodule