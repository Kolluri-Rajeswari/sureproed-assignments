module dlatch (
    input d, 
    input ena,
    output reg q
);

    always @(*) begin
        if (ena)
            q = d;
    end

endmodule
