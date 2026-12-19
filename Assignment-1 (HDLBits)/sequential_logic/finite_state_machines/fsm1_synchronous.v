// Note the Verilog-1995 module declaration syntax here:
module fsm1_synchronous(clk, reset, in, out);
    input clk;
    input reset;    // Synchronous reset to state B
    input in;
    output out;

    // Fill in state name declarations
    parameter A = 1'b0, B = 1'b1;
    reg present_state, next_state;

    // Combinational next-state logic
    always @(*) begin
        case (present_state)
            A: next_state = in ? A : B;
            B: next_state = in ? B : A;
        endcase
    end

    // Sequential state flip-flops with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            present_state <= B;
        end else begin
            present_state <= next_state;
        end
    end

    // Moore output logic (depends only on present_state)
    assign out = (present_state == B);

endmodule
