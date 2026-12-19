module mux_2to1( 
    input a, b, sel,
    output reg out ); 
	//assign out = sel ? b : a;
    /*always @ (*) begin
        out = sel ? b : a;
    end*/
    always @ (*) begin
        if(sel) begin
            out = b;
        end
        else begin
            out = a;
        end       
    end
endmodule
