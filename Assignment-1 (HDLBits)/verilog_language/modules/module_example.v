module module_example ( input a, input b, output out );
    
    mod_a inst(.in1(a),
               .in2(b),
               .out(out)
             );

endmodule
