module adder (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);
    wire c1,c2,c3;
    
    fa fa0(x[0],y[0],1'b0,c1,sum[0]);
    fa fa1(x[1],y[1],c1,c2,sum[1]);
    fa fa2(x[2],y[2],c2,c3,sum[2]);
    fa fa3(x[3],y[3],c3,sum[4],sum[3]);

endmodule

module fa( 
    input a, b, cin,
    output cout, sum );
	assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
