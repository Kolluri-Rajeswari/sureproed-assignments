module birthday_mealy_sep27 (
    input      clk,
    input      rst,
    input      in,
    output reg out
);

    wire [8:0] parallel_out;

    birthday_sipo_sep27 sipo (
        .clk(clk),
        .rst(rst),
        .serial_in(in),
        .parallel_out(parallel_out)
    );

    always @(posedge clk or posedge rst) begin
        if (rst)
            out <= 1'b0;
        else if ({parallel_out[7:0], in} == 9'b100111011)
            out <= 1'b1;
        else
            out <= 1'b0;
    end

endmodule
