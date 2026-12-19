module edgedetect (
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);
    reg [7:0] in_d; //delaying the input by 1 clk to detect the edge

    always @(posedge clk) begin
        in_d  <= in;
        pedge <= ~in_d & in;
    end
endmodule
