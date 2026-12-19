module mux_dff1 (
    input clk,
    input w, R, E, L,
    output reg Q
);
    always @ (posedge clk) begin
        if(L)
        	Q <= R;
        else if(E)
            Q <= w;
        else
            Q <= Q;
    end

endmodule
