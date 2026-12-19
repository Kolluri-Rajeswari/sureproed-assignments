// ---------- Write FSM (clkA) ----------
module wr_fsm (
    input clkA, input rst, input full,
    output wr_en, output [7:0] wr_data, output [1:0] state_dbg
);
    localparam WRITE = 2'd0, WAIT = 2'd1;
    reg [1:0] state, next_state;
    reg [7:0] pat_cnt;                       // 0,1,2,...,255,0,...

    // WRITE -> WAIT when full ; WAIT -> WRITE when !full
    always @(*) begin
        next_state = state;
        case (state)
            WRITE: if (full)  next_state = WAIT;
            WAIT:  if (!full) next_state = WRITE;
            default: next_state = WRITE;
        endcase
    end

    assign wr_en = (state == WRITE) && !full && !rst;   // no write during reset
    assign wr_data   = pat_cnt;
    assign state_dbg = state;

    always @(posedge clkA) begin
        if (rst) begin state <= WRITE; pat_cnt <= 8'd0; end
        else begin
            state <= next_state;
            if (wr_en) pat_cnt <= pat_cnt + 8'd1;  // increment only on successful write
        end
    end
endmodule
