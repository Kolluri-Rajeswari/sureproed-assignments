module dff_with_sr (
    input clk,
    input d, 
    input r,   // synchronous reset
    output q);
    
    always @ (posedge clk) begin
        if(r)
            q <= 1'b0;
        else
            q <= d;
    end
       
endmodule
