module wb_mux(
    input  logic [31:0] alu_result,
    input  logic [31:0] memory_data,
    input  logic [31:0] pc_plus4,
    input  logic [31:0] immediate,
    input  logic [1:0]  wb_select,
    output logic [31:0] write_data
);

    always_comb begin
        case (wb_select)
            2'b00: write_data = alu_result;
            2'b01: write_data = memory_data;
            2'b10: write_data = pc_plus4;
            2'b11: write_data = immediate;
            default: write_data = 32'b0;
        endcase
    end

endmodule