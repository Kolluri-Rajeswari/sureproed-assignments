`timescale 1ns / 1ps

module tb_birthday_sipo_sep27;

    reg clk;
    reg rst;
    reg serial_in;
    wire [8:0] parallel_out;

    birthday_sipo_sep27 dut (
        .clk(clk),
        .rst(rst),
        .serial_in(serial_in),
        .parallel_out(parallel_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        serial_in = 0;

        #12 rst = 0;

        @(negedge clk) serial_in = 1;
        @(negedge clk) serial_in = 0;
        @(negedge clk) serial_in = 0;
        @(negedge clk) serial_in = 1;
        @(negedge clk) serial_in = 1;
        @(negedge clk) serial_in = 1;
        @(negedge clk) serial_in = 0;
        @(negedge clk) serial_in = 1;
        @(negedge clk) serial_in = 1;

        #10;
        $finish;
    end

endmodule
