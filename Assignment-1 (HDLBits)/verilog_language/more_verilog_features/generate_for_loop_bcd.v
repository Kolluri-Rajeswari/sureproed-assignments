module generate_for_loop_bcd( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum 
);

    wire [99:0] carry;

    bcd_fadd fadd_0 (
        .a(a[3:0]),
        .b(b[3:0]),
        .cin(cin),
        .cout(carry[0]),
        .sum(sum[3:0])
    );

    genvar i;
    generate
        for (i = 1; i < 100; i = i + 1) begin : bcd_chain
            bcd_fadd fadd_inst (
                .a(a[4*i +: 4]),
                .b(b[4*i +: 4]),
                .cin(carry[i-1]),
                .cout(carry[i]),
                .sum(sum[4*i +: 4])
            );
        end
    endgenerate

    assign cout = carry[99];

endmodule
