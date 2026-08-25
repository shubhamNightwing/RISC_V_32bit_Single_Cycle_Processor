module ALUSrcMux(
  input logic [31:0]read_data2,
  input logic [31:0]immediate,
  input logic ALUSrc,
  output logic [31:0]out_data2
);
  
  assign out_data2=(ALUSrc)?immediate:read_data2;
  
endmodule



