module control_unit (clk, rst, instruction, enableRegisterin, enableRegisterout, opcode, extern, data, done);
    input clk;
    input rst;
    input [15:0] instruction;
    output [15:0] enableRegisterin, enableRegisterout, data;
    output [2:0] opcode;
    output extern;
    output done;

    wire [3:0] current_state;
    wire [3:0] next_state;

    state_reg state_register (.D(next_state), .clk(clk), .rst(rst),.Q(current_state));
    next_state next_state_logic (.instruction(instruction), .current_state(current_state), .next_state(next_state));
    output_state output_state_logic (.state(current_state), .instruction(instruction), .Rin(enableRegisterin), .Rout(enableRegisterout), .opcode(opcode), .extern(extern), .data(data), .done(done));

endmodule
