`timescale 1ns / 1ps

module birthdate_mealy_sep27 (
    input       clk,
    input       rst,
    input       in,
    output  reg out
);

    localparam [3:0] S0 = 4'd0,
                     S1 = 4'd1,
                     S2 = 4'd2,
                     S3 = 4'd3,
                     S4 = 4'd4,
                     S5 = 4'd5,
                     S6 = 4'd6,
                     S7 = 4'd7,
                     S8 = 4'd8;

    reg [3:0] state, next_state;

    // 1. Next State Decision Logic
    always @(*) begin
        next_state = S0;
        case (state)
            S0: next_state = in ? S1 : S0;
            S1: next_state = in ? S1 : S2;
            S2: next_state = in ? S1 : S3;
            S3: next_state = in ? S4 : S0;
            S4: next_state = in ? S5 : S2;
            S5: next_state = in ? S6 : S2;
            S6: next_state = in ? S1 : S7;
            S7: next_state = in ? S8 : S3;
            S8: next_state = in ? S1 : S2;
            default: next_state = S0;
        endcase
    end

    // 2. Next State Transition Logic
    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    // 3. Derive the output
    always @(posedge clk or posedge rst) begin
        if (rst)
            out <= 1'b0;
        else
            out <= (state == S8 && in);
    end

endmodule
