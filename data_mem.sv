module data_mem(
    input  logic        clk,
    input  logic        MemWrite,
    input  logic        MemRead,
    input  logic [31:0] address,
    input  logic [31:0] write_data,
    output logic [31:0] read_data
);

    logic [31:0] mem [0:255];
    logic [7:0] index;

    assign index = address[9:2];

    // Read
    always_comb begin
        if (MemRead)
            read_data = mem[index];
        else
            read_data = 32'b0;
    end

    // Write
    always_ff @(posedge clk) begin
        if (MemWrite)
            mem[index] <= write_data;
    end

endmodule