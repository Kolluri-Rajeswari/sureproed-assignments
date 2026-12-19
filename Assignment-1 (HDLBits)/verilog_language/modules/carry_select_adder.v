module carry_select_adder(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);

    wire carry;
    wire [15:0] sum_high_0, sum_high_1;

    add16 adder_low (
        .a(a[15:0]),
        .b(b[15:0]),
        .cin(1'b0),
        .sum(sum[15:0]),
        .cout(carry)
    );
    
    add16 adder_high_0 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b0),
        .sum(sum_high_0),
        .cout()
    );
    
    add16 adder_high_1 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b1),
        .sum(sum_high_1),
        .cout()
    );

    assign sum[31:16] = carry ? sum_high_1 : sum_high_0;

endmodule
