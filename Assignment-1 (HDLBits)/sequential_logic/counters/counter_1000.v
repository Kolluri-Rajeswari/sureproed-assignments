module counter_1000 (
    input clk,
    input reset,
    output OneHertz,
    output [2:0] c_enable
);
    wire [3:0] q0, q1, q2;

    assign c_enable[0] = 1'b1;
    assign c_enable[1] = (q0 == 4'd9) && c_enable[0];
    assign c_enable[2] = (q1 == 4'd9) && c_enable[1];

    bcdcount counter0 (
        .clk(clk),
        .reset(reset),
        .enable(c_enable[0]),
        .Q(q0)
    );

    bcdcount counter1 (
        .clk(clk),
        .reset(reset),
        .enable(c_enable[1]),
        .Q(q1)
    );

    bcdcount counter2 (
        .clk(clk),
        .reset(reset),
        .enable(c_enable[2]),
        .Q(q2)
    );

    assign OneHertz = (q2 == 4'd9) && c_enable[2];
endmodule
