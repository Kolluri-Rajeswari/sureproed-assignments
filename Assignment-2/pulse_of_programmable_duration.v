module pulse_of_programmable_duration #(
    parameter PULSE_DURATION = 3,  // Clock cycles output stays HIGH
    parameter PULSE_PERIOD   = 8   // Total clock cycles per period (HIGH + LOW)
)(
    input  wire clk,
    input  wire rst,       // Active-high synchronous reset
    output reg  pulse_out
);

    // Counter to track cycles within a period
    integer count;

    always @(posedge clk) begin
        if (rst) begin
            count     <= 0;
            pulse_out <= 1'b0;
        end else begin
            // Drive HIGH for PULSE_DURATION cycles, LOW for the rest
            if (count < PULSE_DURATION)
                pulse_out <= 1'b1;
            else
                pulse_out <= 1'b0;

            // Increment and wrap around at PULSE_PERIOD - 1
            if (count == PULSE_PERIOD - 1)
                count <= 0;
            else
                count <= count + 1;
        end
    end

endmodule
