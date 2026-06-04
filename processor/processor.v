module processor(clk, rst);
    input clk, rst;

    wire [9:0] pc_address;
    wire [15:0] instruction;
    wire done;

    program_counter pc(.done(done), .rst(rst), .enable(1'b1), .branch(2'b00), .k(10'b0), .clk(clk), .address(pc_address));
    instruction_memory imem(.address(pc_address), .data(instruction));
    datapath data_ins (.clk(clk), .rst(rst), .instruction(instruction), .data(instruction), .done(done));
    

endmodule
