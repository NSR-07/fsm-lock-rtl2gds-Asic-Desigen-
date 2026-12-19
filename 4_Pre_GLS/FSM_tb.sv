`timescale 1ns/1ps

module FSM_tb;

    reg clk;
    reg rst_n;
    reg din;
    wire unlock;

    // DUT Instantiation
   FSM_chip dut (
        .clk_pad    (clk),
        .rst_pad  (rst_n),
        .din_pad    (din),
        .unlock_pad (unlock)
    );

    // Clock Generation (20 ns period)
    initial clk = 0;
    always #10 clk = ~clk;

    initial begin
        $dumpfile("FSM_tb.vcd");
        $dumpvars(0, FSM_tb);

        // -------------------------------
        // Initial Reset
        // -------------------------------
        rst_n = 0;
        din   = 0;
        repeat (2) @(posedge clk);
        #1 rst_n = 1;

        // -------------------------------
        // Test Case 1: Incorrect Sequence
        // Input Sequence: 1100
        // Expected Result: unlock = 0
        // -------------------------------
        $display("\n===== Test Case 1: Incorrect Sequence (1100) =====");

        @(posedge clk); #1 din = 1;
        @(posedge clk); #1 din = 1;
        @(posedge clk); #1 din = 0;
        @(posedge clk); #1 din = 0;

        // -------------------------------
        // Reset before Test Case 2
        // -------------------------------
        @(posedge clk); #1 rst_n = 0;
        @(posedge clk); #1 rst_n = 1;

        // -------------------------------
        // Test Case 2: Correct Sequence
        // Input Sequence: 1011
        // Expected Result: unlock = 1
        // -------------------------------
        $display("\n===== Test Case 2: Correct Sequence (1011) =====");

        @(posedge clk); #1 din = 1;
        @(posedge clk); #1 din = 0;
        @(posedge clk); #1 din = 1;
        @(posedge clk); #1 din = 1;

        // Observe unlock signal
        repeat (3) @(posedge clk);

        // Remove input
        #1 din = 0;

        // Observe unlock deassertion
        repeat (2) @(posedge clk);

        $display("\n===== Functional Simulation Completed Successfully =====");

        $finish;
    end

endmodule
