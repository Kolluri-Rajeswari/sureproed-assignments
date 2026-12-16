    `timescale 1ns/1ps
    
    module dual_port_ram_tb;
    
        reg         clk = 0;
        reg         rst = 0;
        reg         i_we = 0;
    
        reg  [7:0]  i_waddr = 0;
        reg  [7:0]  i_raddr = 0;
    
        reg  [31:0] i_data = 0;
        wire [31:0] o_data;
    
        integer i;
        integer errors = 0;
    
        // Clock generation (10 ns period)
        always #5 clk = ~clk;
    
        // DUT
        dual_port_ram #(
            .MEM_DEPTH(256),
            .MEM_WIDTH(32)
        ) dut (
            .clk(clk),
            .rst(rst),
            .i_we(i_we),
            .i_waddr(i_waddr),
            .i_data(i_data),
            .i_raddr(i_raddr),
            .o_data(o_data)
        );
    
        initial begin
    
            // ---------------- Reset ----------------
            rst = 1;
            @(negedge clk);
            @(negedge clk);
            rst = 0;
    
            // =====================================================
            // 3.1 SIMPLE TEST
            // =====================================================
    
            $display("SIMPLE MEMORY TEST");
    
            // Write addr 5 and addr 10
            @(negedge clk);
            i_we = 1;
            i_waddr = 5;
            i_data = 32'hDEADBEEF;
    
            @(negedge clk);
            i_waddr = 10;
            i_data = 32'hCAFEBABE;
    
            @(negedge clk);
            i_we = 0;
    
            // Read addr 5 - latency demonstration
            i_raddr = 5;
    
            #1;
            $display("t=%0t addr 5 applied -> %h (not valid yet)",
                      $time, o_data);
    
            @(posedge clk);
            #1;
            $display("t=%0t 1 clock later -> %h (valid, latency = 1 cycle)",
                      $time, o_data);
    
            if (o_data !== 32'hDEADBEEF) begin
                errors = errors + 1;
                $display("ERROR addr=5 expected=DEADBEEF received=%08h",
                          o_data);
            end
    
            // Read addr 10
            @(negedge clk);
            i_raddr = 10;
    
            @(posedge clk);
            #1;
            $display("addr 10 -> %h", o_data);
    
            if (o_data !== 32'hCAFEBABE) begin
                errors = errors + 1;
                $display("ERROR addr=10 expected=CAFEBABE received=%08h",
                          o_data);
            end
    
            // =====================================================
            // SIMULTANEOUS READ AND WRITE
            // =====================================================
    
            $display("--------------------------------");
            $display("SIMULTANEOUS READ AND WRITE");
    
            @(negedge clk);
            i_we = 1;
            i_waddr = 20;
            i_data = 32'h12345678;
            i_raddr = 5;
    
            @(posedge clk);
            #1;
    
            $display("Write addr 20 = %h", i_data);
            $display("Read  addr 5  = %h", o_data);
    
            if (o_data !== 32'hDEADBEEF) begin
                errors = errors + 1;
                $display("ERROR simultaneous access");
            end
    
            // Read back addr 20
            @(negedge clk);
            i_we = 0;
            i_raddr = 20;
    
            @(posedge clk);
            #1;
    
            $display("addr 20 readback -> %h", o_data);
    
            if (o_data !== 32'h12345678) begin
                errors = errors + 1;
                $display("ERROR addr=20 expected=12345678 received=%08h",
                          o_data);
            end
    
            // =====================================================
            // 3.2 AUTOMATIC MEMORY TEST
            // =====================================================
    
            $display("--------------------------------");
            $display("AUTOMATIC MEMORY TEST");
    
            // Step 1: Write all 256 locations
            for (i = 0; i < 256; i = i + 1) begin
    
                @(negedge clk);
    
                i_we    = 1;
                i_waddr = i;
                i_data  = i;
    
            end
    
            // All writes complete before readback
            @(negedge clk);
            i_we = 0;
    
            // Step 2 and 3: Read and check
            for (i = 0; i < 256; i = i + 1) begin
    
                @(negedge clk);
                i_raddr = i;
    
                @(posedge clk);
                #1;
    
                if (o_data !== i) begin
    
                    errors = errors + 1;
    
                    $display(
                        "ERROR addr=%0d expected=%08h received=%08h",
                        i, i, o_data
                    );
    
                end
            end
    
            // =====================================================
            // FINAL REPORT
            // =====================================================
    
            $display("--------------------------------");
            $display("MEMORY TEST COMPLETE");
            $display("Addresses tested : 256");
            $display("Errors           : %0d", errors);
    
            if (errors == 0)
                $display("RESULT           : PASS");
            else
                $display("RESULT           : FAIL");
    
            $display("--------------------------------");
    
            $finish;
    
        end
    
    endmodule
