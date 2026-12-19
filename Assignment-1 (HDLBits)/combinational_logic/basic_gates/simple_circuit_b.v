module simple_circuit_b ( input x, input y, output z );
    assign z = ~(x ^ y);
endmodule
