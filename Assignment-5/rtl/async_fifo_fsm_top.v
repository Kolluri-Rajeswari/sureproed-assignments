// ---------- Top ----------
module async_fifo_fsm_top (
    input clkA, input clkB, input rst,
    output wr_en, output [7:0] wr_data, output full,
    output rd_en, output [7:0] rd_data, output empty,
    output data_valid, output err_flag, output [31:0] good_cnt
);
    wire rstA, rstB;
    rst_sync u_rsA (.clk(clkA), .arst(rst), .srst(rstA));
    rst_sync u_rsB (.clk(clkB), .arst(rst), .srst(rstB));

    wr_fsm u_wr (.clkA(clkA), .rst(rstA), .full(full), .wr_en(wr_en),
                 .wr_data(wr_data), .state_dbg());
    async_fifo_64x8 u_fifo (.clkA(clkA), .rstA(rstA), .wr_en(wr_en), .wr_data(wr_data), .full(full),
                            .clkB(clkB), .rstB(rstB), .rd_en(rd_en), .rd_data(rd_data), .empty(empty));
    rd_fsm u_rd (.clkB(clkB), .rst(rstB), .empty(empty), .rd_data(rd_data), .rd_en(rd_en),
                 .data_valid(data_valid), .err_flag(err_flag), .good_cnt(good_cnt), .state_dbg());
endmodule
