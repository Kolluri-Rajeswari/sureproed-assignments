// ---------- Reset synchronizer: async assert, sync deassert ----------
module rst_sync (input clk, input arst, output srst);
    reg [1:0] r;
    always @(posedge clk or posedge arst)
        if (arst) r <= 2'b11;
        else      r <= {r[0], 1'b0};
    assign srst = r[1];
endmodule

// ---------- Async FIFO 64x8, gray-code pointers, registered full/empty ----------
module async_fifo_64x8 #(
    parameter WIDTH = 8, parameter DEPTH = 64, parameter ADDR_W = 6
)(
    input clkA, input rstA, input wr_en, input [WIDTH-1:0] wr_data, output reg full,
    input clkB, input rstB, input rd_en, output reg [WIDTH-1:0] rd_data, output reg empty
);
    reg [WIDTH-1:0] mem [0:DEPTH-1];
    reg [ADDR_W:0] wptr_bin, wptr_gray, rptr_bin, rptr_gray;
    reg [ADDR_W:0] rptr_gray_s1, rptr_gray_s2;   // clkB -> clkA
    reg [ADDR_W:0] wptr_gray_s1, wptr_gray_s2;   // clkA -> clkB

    // next-state uses REGISTERED full/empty -> no comb loop
    wire [ADDR_W:0] wptr_bin_next  = wptr_bin + (wr_en & ~full);
    wire [ADDR_W:0] wptr_gray_next = (wptr_bin_next >> 1) ^ wptr_bin_next;
    wire [ADDR_W:0] rptr_bin_next  = rptr_bin + (rd_en & ~empty);
    wire [ADDR_W:0] rptr_gray_next = (rptr_bin_next >> 1) ^ rptr_bin_next;

    // ---- Write domain (clkA) ----
    always @(posedge clkA) begin
        if (rstA) begin
            wptr_bin <= 0; wptr_gray <= 0; full <= 1'b0;
        end else begin
            if (wr_en && !full) mem[wptr_bin[ADDR_W-1:0]] <= wr_data;
            wptr_bin  <= wptr_bin_next;
            wptr_gray <= wptr_gray_next;
            // full: next wptr gray == rptr gray with top 2 bits inverted
            full <= (wptr_gray_next ==
                    {~rptr_gray_s2[ADDR_W:ADDR_W-1], rptr_gray_s2[ADDR_W-2:0]});
        end
    end
    always @(posedge clkA) begin   // 2-FF sync of read pointer
        if (rstA) {rptr_gray_s2, rptr_gray_s1} <= 0;
        else begin rptr_gray_s1 <= rptr_gray; rptr_gray_s2 <= rptr_gray_s1; end
    end

    // ---- Read domain (clkB) ----
    always @(posedge clkB) begin
        if (rstB) begin
            rptr_bin <= 0; rptr_gray <= 0; rd_data <= 0; empty <= 1'b1;
        end else begin
            if (rd_en && !empty) rd_data <= mem[rptr_bin[ADDR_W-1:0]];
            rptr_bin  <= rptr_bin_next;
            rptr_gray <= rptr_gray_next;
            empty <= (rptr_gray_next == wptr_gray_s2);
        end
    end
    always @(posedge clkB) begin   // 2-FF sync of write pointer
        if (rstB) {wptr_gray_s2, wptr_gray_s1} <= 0;
        else begin wptr_gray_s1 <= wptr_gray; wptr_gray_s2 <= wptr_gray_s1; end
    end
endmodule
