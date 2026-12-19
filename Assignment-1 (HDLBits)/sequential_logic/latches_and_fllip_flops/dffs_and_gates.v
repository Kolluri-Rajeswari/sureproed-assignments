module dffs_and_gates (
    input clk,
    input x,
    output z
);

    reg w1, w2, w3;
    wire d1, d2, d3;

    assign d1 = w1 ^ x;
    assign d2 = ~w2 & x;
    assign d3 = ~w3 | x;

    always @(posedge clk) begin
        w1 <= d1;
        w2 <= d2;
        w3 <= d3;
    end

    assign z = ~(w1 | w2 | w3);

endmodule
