module shift_register2 (
    input [3:0] SW,
    input [3:0] KEY,
    output [3:0] LEDR
);

    wire clk = KEY[0];
    wire E   = KEY[1];
    wire L   = KEY[2];
    wire w   = KEY[3];

    // Stage 3 (MSB, Q3): left neighbor shift input is w
    MUXDFF stage3 (
        .clk(clk),
        .w(w),
        .R(SW[3]),
        .E(E),
        .L(L),
        .Q(LEDR[3])
    );

    // Stage 2 (Q2): left neighbor shift input is LEDR[3]
    MUXDFF stage2 (
        .clk(clk),
        .w(LEDR[3]),
        .R(SW[2]),
        .E(E),
        .L(L),
        .Q(LEDR[2])
    );

    // Stage 1 (Q1): left neighbor shift input is LEDR[2]
    MUXDFF stage1 (
        .clk(clk),
        .w(LEDR[2]),
        .R(SW[1]),
        .E(E),
        .L(L),
        .Q(LEDR[1])
    );

    // Stage 0 (LSB, Q0): left neighbor shift input is LEDR[1]
    MUXDFF stage0 (
        .clk(clk),
        .w(LEDR[1]),
        .R(SW[0]),
        .E(E),
        .L(L),
        .Q(LEDR[0])
    );

endmodule

module MUXDFF (
    input clk,
    input w,
    input R,
    input E,
    input L,
    output reg Q
);

    wire mux1_out = E ? w : Q;
    wire mux2_out = L ? R : mux1_out;

    always @(posedge clk) begin
        Q <= mux2_out;
    end

endmodule
