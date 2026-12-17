module birthdate_sipo_sep27 (
    input            clk,
    input            rst,
    input            serial_in,
    output reg [8:0] parallel_out,
    output           out
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            parallel_out <= 9'b0;
        else
            parallel_out <= {parallel_out[7:0], serial_in};
    end

    assign out = (parallel_out == 9'b100111011);

endmodule
