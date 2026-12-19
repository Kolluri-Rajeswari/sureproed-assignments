`timescale 1ns / 1ps
module tb_async_fifo_fsm;
    reg clkA = 0, clkB = 0, rst = 1;
    real half_A = 5.0, half_B = 5.0;
    wire wr_en, full, rd_en, empty, data_valid, err_flag;
    wire [7:0] wr_data, rd_data;
    wire [31:0] good_cnt;

    integer errors = 0, wr_cnt = 0, rd_cnt = 0, full_cyc = 0, empty_cyc = 0;

    always #(half_A) clkA = ~clkA;
    initial begin #3.1; forever #(half_B) clkB = ~clkB; end  // phase offset -> truly async

    async_fifo_fsm_top dut (.clkA(clkA), .clkB(clkB), .rst(rst), .wr_en(wr_en), .wr_data(wr_data),
        .full(full), .rd_en(rd_en), .rd_data(rd_data), .empty(empty),
        .data_valid(data_valid), .err_flag(err_flag), .good_cnt(good_cnt));

    // Checkers
    always @(posedge clkA) if (!rst) begin
        if (full && wr_en) begin errors = errors + 1; $error("WRITE while FULL @%0t", $time); end
        if (wr_en) wr_cnt = wr_cnt + 1;
        if (full)  full_cyc = full_cyc + 1;
    end
    always @(posedge clkB) if (!rst) begin
        if (empty && rd_en) begin errors = errors + 1; $error("READ while EMPTY @%0t", $time); end
        if (rd_en)  rd_cnt = rd_cnt + 1;
        if (empty)  empty_cyc = empty_cyc + 1;
    end

    task run_case(input real ha, input real hb, input [8*16-1:0] tag);
        begin
            half_A = ha; half_B = hb;
            rst = 1; #50;
            errors = 0; wr_cnt = 0; rd_cnt = 0; full_cyc = 0; empty_cyc = 0;
            rst = 0;
            #20000;
            if (err_flag) errors = errors + 1;
            if (good_cnt < rd_cnt - 2) errors = errors + 1;   // allow in-flight reads
            if (wr_cnt - rd_cnt > 64 || wr_cnt < rd_cnt) errors = errors + 1;
            $display("[%0s] wr=%0d rd=%0d good=%0d err_flag=%b full_cycles=%0d empty_cycles=%0d -> %s",
                     tag, wr_cnt, rd_cnt, good_cnt, err_flag, full_cyc, empty_cyc,
                     (errors == 0) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        $dumpfile("async_fifo.vcd");
        $dumpvars(0, tb_async_fifo_fsm);
        run_case(5.0,   5.0,   "CASE1_100_100");
        run_case(5.0,   6.667, "CASE2_100_75");
        run_case(6.667, 5.0,   "CASE3_75_100");
        $finish;
    end
endmodule
