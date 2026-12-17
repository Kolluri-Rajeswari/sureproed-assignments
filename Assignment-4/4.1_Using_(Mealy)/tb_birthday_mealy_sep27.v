`timescale 1ns/1ps

module tb_birthday_mealy_sep27;

    reg clk;
    reg rst;
    reg in;
    wire out;

    birthday_mealy_sep27 dut (
        .clk(clk),
        .rst(rst),
        .in(in),
        .out(out)
    );

    always #5 clk = ~clk;

    reg [31:0] data = 32'b11010100111011010110011101101010;
    integer i;

    initial begin
        clk = 0;
        rst = 1;
        in = 0;

        #12 rst = 0;

        for (i = 31; i >= 0; i = i-1) begin
            @(negedge clk);
            in = data[i];
        end

        #20 $finish;
    end

endmodule
