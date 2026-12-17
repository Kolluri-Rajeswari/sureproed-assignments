`timescale 1ns/1ps

module tb_birthdate_sipo_sep27;

    reg clk = 0;
    reg rst = 1;
    reg serial_in = 0;
    wire [8:0] parallel_out;
    wire out;

    birthdate_sipo_sep27 dut (
        .clk(clk),
        .rst(rst),
        .serial_in(serial_in),
        .parallel_out(parallel_out),
        .out(out)
    );

    always #5 clk = ~clk;

    reg [31:0] data = 32'b11010100111011010110011101101010;
    integer i;

    initial begin
        #12 rst = 0;

        for (i = 31; i >= 0; i = i-1) begin
            @(negedge clk);
            serial_in = data[i];
        end

        #20 $finish;
    end

endmodule
