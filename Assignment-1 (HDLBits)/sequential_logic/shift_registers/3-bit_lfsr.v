module three_bit_lfsr (
	input [2:0] SW,      // R
	input [1:0] KEY,     // L and clk
	output [2:0] LEDR);  // Q
    
    wire clk = KEY[0];
    wire L   = KEY[1];
    wire [2:0] R = SW;

    always @(posedge clk) begin
        if (L) begin
            LEDR[2:0] <= R;
        end else begin
            LEDR[0] <= LEDR[2];
            LEDR[1] <= LEDR[0];
            LEDR[2] <= LEDR[1] ^ LEDR[2];
        end
    end

endmodule
