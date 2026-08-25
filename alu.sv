`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.08.2026 18:39:37
// Design Name: 
// Module Name: alu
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


module alu (
  input  logic [31:0] A,
  input  logic [31:0] B,

  input  logic [3:0] alu_control,

  output logic  [31:0] result,

    output logic Z,N,C,V
);
    parameter DATA_WIDTH = 32;
    parameter CONTROL_WIDTH = 4;
    
    // C => carry flag
    // v => overflow flag
    // ------------------------------------------------------------
    // ALU Operation Encoding
    // ------------------------------------------------------------

    localparam ALU_ADD  = 4'b0000;
    localparam ALU_SUB  = 4'b0001;
    localparam ALU_AND  = 4'b0010;
    localparam ALU_OR   = 4'b0011;
    localparam ALU_XOR  = 4'b0100;
    localparam ALU_SLL  = 4'b0101; // shift logical left
    localparam ALU_SRL  = 4'b0110; // shift right logical
    localparam ALU_SRA  = 4'b0111;
    localparam ALU_SLT  = 4'b1000;
    localparam ALU_SLTU = 4'b1001;

    // ------------------------------------------------------------
    // Internal signals
    // ------------------------------------------------------------

    logic [DATA_WIDTH:0] arithmetic_result;
  logic [DATA_WIDTH-1:0] NOT_B;
    // ------------------------------------------------------------
    // ALU
    // ------------------------------------------------------------

  always_comb begin

        // Default values
        result = {DATA_WIDTH{1'b0}};
        V      = 1'b0;
        C      = 1'b0;

        unique case (alu_control)

            // ------------------------------------------------
            // ADD
            // ------------------------------------------------
            ALU_ADD: begin

                arithmetic_result = {1'b0,A} +
                                    {1'b0,B};

                result = arithmetic_result[DATA_WIDTH-1:0];

                C = arithmetic_result[DATA_WIDTH];

                V = (~(A[DATA_WIDTH-1] ^
                       B[DATA_WIDTH-1])) &
                    (result[DATA_WIDTH-1] ^
                     A[DATA_WIDTH-1]);
            end

            // ------------------------------------------------
            // SUB
            // ------------------------------------------------
            ALU_SUB: begin
              
              NOT_B=~B;
              arithmetic_result = {1'b0,A} + {NOT_B[31],NOT_B} +
                                    1'b1;

                result = arithmetic_result[DATA_WIDTH-1:0];

                C = arithmetic_result[DATA_WIDTH];

                V = ~(A[DATA_WIDTH-1] ^
                     B[DATA_WIDTH-1]) &
                    (result[DATA_WIDTH-1] ^
                     A[DATA_WIDTH-1]);
            end

            // ------------------------------------------------
            // AND
            // ------------------------------------------------
            ALU_AND: begin
                result = A & B;
            end

            // ------------------------------------------------
            // OR
            // ------------------------------------------------
            ALU_OR: begin
                result = A | B;
            end

            // ------------------------------------------------
            // XOR
            // ------------------------------------------------
            ALU_XOR: begin
                result = A ^ B;
            end

            // ------------------------------------------------
            // Shift Left Logical
            // ------------------------------------------------
            ALU_SLL: begin
              result = A << B[CONTROL_WIDTH:0];
            end

            // ------------------------------------------------
            // Shift Right Logical
            // ------------------------------------------------
            ALU_SRL: begin
                result = A >> B[CONTROL_WIDTH:0];
            end

            // ------------------------------------------------
            // Shift Right Arithmetic
            // ------------------------------------------------
            ALU_SRA: begin
              result = $signed(A) >>> B[CONTROL_WIDTH:0];
            end

            // ------------------------------------------------
            // Set Less Than - Signed
            // ------------------------------------------------
            ALU_SLT: begin
                result = {{(DATA_WIDTH-1){1'b0}},
                          ($signed(A) < $signed(B))};
            end

            // ------------------------------------------------
            // Set Less Than - Unsigned
            // ------------------------------------------------
            ALU_SLTU: begin
                result = {{(DATA_WIDTH-1){1'b0}},
                          (A < B)};
            end

            // ------------------------------------------------
            // Invalid operation
            // ------------------------------------------------
            default: begin
                result = {DATA_WIDTH{1'b0}};
            end

        endcase
    end

    // ------------------------------------------------------------
    // Flags
    // ------------------------------------------------------------

    assign Z = ~|result;

    assign N = result[DATA_WIDTH-1];

endmodule