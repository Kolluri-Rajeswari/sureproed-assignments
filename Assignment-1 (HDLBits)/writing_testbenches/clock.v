module clock ( );

    reg clk;

    dut u_dut (
        .clk(clk)
    );
    
    initial begin
        clk = 1'b0;
    end

    always #5 clk = ~clk;
    
endmodule
