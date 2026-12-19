module adder_subtractor(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);

    wire carry;
    wire [31:0] b_xor;

    assign b_xor = b ^ {32{sub}};

    add16 adder_low (
        .a(a[15:0]),
        .b(b_xor[15:0]),
        .cin(sub),
        .sum(sum[15:0]),
        .cout(carry)
    );

    add16 adder_high (
        .a(a[31:16]),
        .b(b_xor[31:16]),
        .cin(carry),
        .sum(sum[31:16]),
        .cout()
    );

endmodule
