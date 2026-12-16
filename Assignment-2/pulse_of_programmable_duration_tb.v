
module pulse_of_programmable_duration_tb;

    reg clk, rst;
    wire pulse1, pulse2, pulse3;

    pulse_of_programmable_duration #(3,8) dut1 (
        .clk(clk),
        .rst(rst),
        .pulse_out(pulse1)
    );

    pulse_of_programmable_duration #(2,6) dut2 (
        .clk(clk),
        .rst(rst),
        .pulse_out(pulse2)
    );

    pulse_of_programmable_duration #(5,10) dut3 (
        .clk(clk),
        .rst(rst),
        .pulse_out(pulse3)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        #20;
        rst = 0;

        #500;
        $finish;
    end

endmodule
