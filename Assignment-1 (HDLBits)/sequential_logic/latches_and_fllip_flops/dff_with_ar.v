module dff_with_ar (
    input clk,
    input d, 
    input ar,   // asynchronous reset
    output reg q);
    
    always @ (posedge clk or posedge ar) begin
        if(ar)
            q <= 1'b0;
        else
            q <= d;
    end
       
endmodule
