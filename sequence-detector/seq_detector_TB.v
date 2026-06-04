// Testbench for 16-bit Synchronous Up-Counter
`timescale 1ns / 1ps

module seq_detector_TB;  // Corrected module name

    // Testbench signals
    reg clk;
    reg rst;
    reg w;
    wire z;

    seq_detector ins_seq_detector(.w(w), .clk(clk), .rst(rst), .z(z));

    initial begin
        clk = 0;
        forever #10 clk = ~clk; // Generate a clock with a period of 20 ns
    end

    initial begin
        // Initialize all inputs
        w = 0;
        #40;
        
        w = 1;
        #20;

        w = 0;
        #80;

        w = 1;
        #100;

        w = 0;
        #40;
        $finish;
    end

    initial begin
        $dumpfile("seq_detector_TB.vcd");
        $dumpvars(0, seq_detector_TB);
    end

endmodule
