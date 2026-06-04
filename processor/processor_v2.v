module processor_v2(clk, rst);
    input clk, rst;

    wire done;
    wire [15:0] instruction;
    wire [9:0] address;

    datapath datapath_ins (.clk(clk), .rst(rst), .instruction(instruction), .done(done));
    program_counter counter (.done(done), .enable(1'b1), .rst(rst), .branch(2'b00), .k(), .clk(clk), .address(address));
    instruction_memory ins_memory (.address(address), .data(instruction));

endmodule