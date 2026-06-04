`timescale 1ns / 1ps

module processor_v2_tb;  // Corrected module name

    // Testbench signals
    reg clk;
    reg rst;
    integer cycle_count;

    // Instantiate the processor module
    processor_v2 uut(.clk(clk), .rst(rst));

    initial begin
        $dumpfile("processor_v2_tb.vcd");
        $dumpvars(0, processor_v2_tb);
    end

    initial begin
        clk = 0;
        cycle_count = 0;
        forever #10 clk = ~clk; // Generate a clock with a period of 20 ns
    end

    initial begin
        cycle_count = 1'b0;
    end
    
    always @(negedge clk) begin
        cycle_count = cycle_count + 1;
        if (cycle_count == 10) begin
            $finish;
        end
    end

    initial begin
        rst = 1;
        #40;
        rst = 0;
    end
    
endmodule

/* iverilog -o processor_tb.vvp processor_tb.v processor.v datapath.v register16.v tristate_buff.v ALU_v2.v control_unit.v next_state.v output_state.v oneHot.v state_reg.v instruction_memory.v program_counter.v */
/* iverilog -o processor_v2_tb.vvp processor_v2_tb.v processor_v2.v datapath.v register16.v tristate_buff.v ALU_v2.v control_unit.v next_state.v output_state.v oneHot.v state_reg.v instruction_memory.v program_counter.v */