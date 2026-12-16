    
    `timescale 1ns / 1ps
    
    module tb_birthday_mealy_sep27;
    
        reg clk;
        reg rst;
        reg in;
        wire out;
    
        birthday_mealy_sep27 dut (
            .clk(clk),
            .rst(rst),
            .in(in),
            .out(out)
        );
    
        always #5 clk = ~clk;
    
        initial begin
            clk = 1'b0;
            rst = 1'b1;
            in = 1'b0;
    
            #12 rst = 1'b0;
    
            @(posedge clk) in = 1'b1;
            @(posedge clk) in = 1'b0;
            @(posedge clk) in = 1'b0;
            @(posedge clk) in = 1'b1;
            @(posedge clk) in = 1'b1;
            @(posedge clk) in = 1'b1;
            @(posedge clk) in = 1'b0;
            @(posedge clk) in = 1'b1;
            @(posedge clk) in = 1'b1;
    
            #20 $finish;
        end
    
    endmodule
