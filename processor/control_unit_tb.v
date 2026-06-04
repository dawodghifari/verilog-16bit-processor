module control_unit_tb;

    reg clk;
    reg rst;
    reg [15:0] instruction;
    wire [15:0] enableRegisterin;
    wire [15:0] enableRegisterout;
    wire [2:0] opcode;
    wire extern;

    control_unit uut (
        .clk(clk),
        .rst(rst),
        .instruction(instruction),
        .enableRegisterin(enableRegisterin),
        .enableRegisterout(enableRegisterout),
        .opcode(opcode),
        .extern(extern)
    );

    initial begin
        $dumpfile("control_unit_tb.vcd");
        $dumpvars(0, control_unit_tb);
    end

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 time units period
    end

    initial begin
        // Reset sequence
        rst = 1;
        #10;
        rst = 0;

        // Load instruction
        instruction = 16'b0000_0001_0000_0000;
        #10;
        instruction = 16'b0000_0000_0001_0000;
        #20;

        instruction = 16'b0000_0101_0000_0000;
        #10;
        instruction = 16'b0000_0000_0010_0000;
        #20;

        instruction = 16'b0001_0001_0000_0000;
        #20;
        instruction = 16'b0010_0000_0010_0000;
        #40;

        instruction = 16'b0000_0101_0000_0000;
        #10;
        instruction = 16'b0000_0000_0110_0000;
        #30;
        $finish;
    end
endmodule

// iverilog -o control_unit_tb.vvp control_unit_tb.v control_unit.v oneHot.v state_reg.v next_state.v output_state.v data.v
