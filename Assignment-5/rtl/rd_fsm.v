// ---------- Read FSM (clkB) ----------
module rd_fsm (
    input clkB, input rst, input empty, input [7:0] rd_data,
    output rd_en, output data_valid, output reg err_flag,
    output reg [31:0] good_cnt, output [1:0] state_dbg
);
    localparam READ = 2'd0, WAIT = 2'd1;
    reg [1:0] state, next_state;
    reg [7:0] exp_cnt;                       // expected data 0,1,...,255,0,...
    reg       rd_pipe;                       // read happened last cycle -> rd_data valid now

    // READ -> WAIT when empty ; WAIT -> READ when !empty
    always @(*) begin
        next_state = state;
        case (state)
            READ: if (empty)  next_state = WAIT;
            WAIT: if (!empty) next_state = READ;
            default: next_state = READ;
        endcase
    end

    assign rd_en      = (state == READ) && !empty;  // never read when empty
    assign data_valid = rd_pipe;                    // aligned with rd_data
    assign state_dbg  = state;

    always @(posedge clkB) begin
        if (rst) begin
            state <= READ; rd_pipe <= 0; exp_cnt <= 8'd0;
            err_flag <= 0; good_cnt <= 0;
        end else begin
            state   <= next_state;
            rd_pipe <= rd_en;                // only real reads
            if (rd_pipe) begin               // rd_data valid, compare with expected
                if (rd_data == exp_cnt) good_cnt <= good_cnt + 1;
                else                    err_flag <= 1'b1;
                exp_cnt <= exp_cnt + 8'd1;
            end
        end
    end
endmodule
