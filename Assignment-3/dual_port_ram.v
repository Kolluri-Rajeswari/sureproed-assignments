module dual_port_ram #(
    parameter MEM_DEPTH = 256,
    parameter MEM_WIDTH = 32
)(
    input                           clk,
    input                           rst,

    // Port A: Write
    input                           i_we,
    input  [$clog2(MEM_DEPTH)-1:0]  i_waddr,
    input  [MEM_WIDTH-1:0]          i_data,

    // Port B: Read
    input  [$clog2(MEM_DEPTH)-1:0]  i_raddr,
    output reg [MEM_WIDTH-1:0]      o_data
);

    reg [MEM_WIDTH-1:0] mem [0:MEM_DEPTH-1];

    // Write operation
    always @(posedge clk) begin
        if (i_we)
            mem[i_waddr] <= i_data;
    end

    // Synchronous read operation
    always @(posedge clk) begin
        if (rst)
            o_data <= 0;
        else
            o_data <= mem[i_raddr];
    end

endmodule
