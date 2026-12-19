module count_clock(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Enable signals for cascading BCD digits
    wire ss_lo_roll = (ss[3:0] == 4'd9);
    wire ss_roll    = (ss == 8'h59);
    wire mm_lo_roll = (mm[3:0] == 4'd9);
    wire mm_roll    = (mm == 8'h59);

    // Seconds counter (00 to 59)
    always @(posedge clk) begin
        if (reset)
            ss <= 8'h00;
        else if (ena) begin
            if (ss_roll)
                ss <= 8'h00;
            else if (ss_lo_roll) begin
                ss[3:0] <= 4'd0;
                ss[7:4] <= ss[7:4] + 4'd1;
            end else
                ss[3:0] <= ss[3:0] + 4'd1;
        end
    end

    // Minutes counter (00 to 59)
    always @(posedge clk) begin
        if (reset)
            mm <= 8'h00;
        else if (ena && ss_roll) begin
            if (mm_roll)
                mm <= 8'h00;
            else if (mm_lo_roll) begin
                mm[3:0] <= 4'd0;
                mm[7:4] <= mm[7:4] + 4'd1;
            end else
                mm[3:0] <= mm[3:0] + 4'd1;
        end
    end

    // Hours counter (01 to 12) and AM/PM indicator
    always @(posedge clk) begin
        if (reset) begin
            hh <= 8'h12;
            pm <= 1'b0;
        end else if (ena && ss_roll && mm_roll) begin
            if (hh == 8'h11) begin
                hh <= 8'h12;
                pm <= ~pm; // Toggle AM/PM at 11:59:59 -> 12:00:00
            end else if (hh == 8'h12) begin
                hh <= 8'h01;
            end else if (hh[3:0] == 4'd9) begin
                hh[3:0] <= 4'd0;
                hh[7:4] <= hh[7:4] + 4'd1;
            end else begin
                hh[3:0] <= hh[3:0] + 4'd1;
            end
        end
    end

endmodule
