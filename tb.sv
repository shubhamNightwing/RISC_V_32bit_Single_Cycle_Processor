`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.08.2026 19:09:24
// Design Name: 
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb;
  
  logic clk,rst_n;
  
  risc_v_cpu uut(.clk(clk),.rst_n(rst_n));
  
  initial begin
    clk=0;
  end
  
  always #15 clk=~clk;
  
  initial begin
    rst_n=0;
    @(posedge clk);
    rst_n=1;
    @(posedge clk);
    @(posedge clk);
    $finish();
  end
  
//  initial begin
//    $dumpfile("dump.vcd");
//    $dumpvars;
//  end
  
endmodule
