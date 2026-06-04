// Testbench for 16-bit Synchronous Up-Counter
`timescale 1ns / 1ps

module datapath_tb;  // Corrected module name

    // Testbench signals
    reg clk;
    reg rst;
    reg [15:0] instruction;

    datapath uut(.clk(clk), .rst(rst), .instruction(instruction));

    initial begin
        $dumpfile("datapath_tb.vcd");
        $dumpvars(0, datapath_tb);
    end

    initial begin
        clk = 0;
        forever #10 clk = ~clk; // Generate a clock with a period of 20 ns
    end

    initial begin
        clk = 0;
        rst = 1'b1;
        instruction = 16'b0000_0000_0000_0000; // Initialization
        //data =  16'b0000_0000_0000_0000; // Initialization
        #40;
        
        rst = 1'b0;
        instruction = 16'b0000_0001_0000_0000; // Load R1
        #20;
        instruction = 16'b0000_0000_0000_0101; // 5 
        #40;
        instruction = 16'b0001_0010_0001_0000; // Move R2 R1 // Data in R2 = 5
        #40;

        instruction = 16'b0000_0011_0000_0000; // Load R3
        #20;

        instruction =  16'b0000_0000_0010_1010; // Data in R3 = 42
        #40;

        instruction = 16'b0010_0011_0010_0000; // Add R3 R2
        #80; // 42 + 5 = 47

        instruction = 16'b0000_0100_0000_0000; // Load R4
        #20;
        instruction =  16'b0000_0000_0011_0110; // Data in R4 = 54
        #40;

        instruction = 16'b0011_0100_0011_0000; // Sub R4 R3
        #80; // 54 - 47 = 7

        instruction = 16'b0000_0101_0000_0000; // Load R5
        #20;
        instruction =  16'b0000_0000_0011_1111; // Data in R5 = 63
        #40;

        instruction = 16'b0100_0101_0100_0000; // Div R5 R4
        #80;

        instruction = 16'b0000_0110_0000_0000; // Load R6
        #20;
        instruction =  16'b0000_0000_0000_1100; // Data in R6 = 12
        #40;

        instruction = 16'b0101_0110_0101_0000; // MUL R6 R5
        #80; // 108

        instruction = 16'b0000_0111_0000_0000; // Load R7
        #20;
        instruction =  16'b0000_0001_0101_1110; // Data in R7 = 350
        #40;

        instruction = 16'b0110_0111_0110_0000; // AND R7 R6
        #80; // 76

        instruction = 16'b0000_1000_0000_0000; // Load R8
        #20;
        instruction =  16'b0000_0001_1010_1011; // Data in R8 = 427
        #40;

        instruction = 16'b0111_1000_0111_0000; // OR R8 R7
        #80; // 495

        instruction = 16'b0000_1001_0000_0000; // Load R9
        #20;
        instruction =  16'b0000_0110_1101_0110; // Data in R9 = 1750
        #40;
        
        instruction = 16'b1000_1001_1000_0000; // XOR R9 R8
        #100; // 1849
        $finish;
    end


endmodule
// iverilog -o datapath_tb.vvp datapath_tb.v datapath.v register16.v tristate_buff.v ALU_v2.v control_unit.v next_state.v output_state.v oneHot.v state_reg.v
// vvp datapath_tb.vvp
// gtkwave datapath.vcd


