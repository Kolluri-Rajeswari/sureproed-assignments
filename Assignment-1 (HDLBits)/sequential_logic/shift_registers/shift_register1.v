module shift_register1 (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out
);
    reg [3:0]d;   // 4 flip-flops in series (d4 -> d3 -> d2 -> d1 -> out)

    always @(posedge clk) begin
        if (~resetn) begin
            d <= 4'd0;
        end else begin
            d <= {in,d[3:1]};
        end
    end

    assign out = d[0];

endmodule
