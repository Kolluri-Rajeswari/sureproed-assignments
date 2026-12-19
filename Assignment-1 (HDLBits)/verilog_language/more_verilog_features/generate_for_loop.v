module generate_for_loop( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum 
);
    
    genvar i;
    fa fa_0 (
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .cout(cout[0]),
        .sum(sum[0])
    );
    generate
        for (i = 1; i < 100; i = i + 1) begin : adder_chain
            fa fa_inst (
                .a(a[i]),
                .b(b[i]),
                .cin(cout[i-1]), 
                .cout(cout[i]),
                .sum(sum[i])
            );
        end
    endgenerate

endmodule

module fa(
    input a,b,
    input cin,
    output cout,
    output sum
);
    
    assign cout = (a & b) | (a & cin) | (cin & b);
    assign sum = a ^ b ^ cin;
    
endmodule
          
