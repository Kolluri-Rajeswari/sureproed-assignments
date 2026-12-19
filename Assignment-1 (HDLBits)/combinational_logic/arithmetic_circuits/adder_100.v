module adder_100( 
    input [99:0] a, b,
    input cin,
    output cout,
    output [99:0] sum );
    
    wire [100:0] c;
    genvar i;
    assign c[0] = cin;
    generate
        for (i = 0; i < 100; i = i + 1)
 		begin : FA_LOOP
        fa FA_inst (
            .a (a[i]),
            .b (b[i]),
            .cin (c[i]),
            .sum (sum[i]),
            .cout (c[i+1])
        );
		end
	endgenerate
    assign cout = c[100]; 
endmodule

module fa( 
    input a, b, cin,
    output cout, sum );
	assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

/*module adder_100( 
    input [99:0] a, b,
    input cin,
    output cout,
    output [99:0] sum );

    assign {cout, sum} = a + b + cin;

endmodule*/
