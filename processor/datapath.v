module datapath(clk, rst, instruction, done);

    input clk, rst;
    input [15:0] instruction;

    output done;

    wire [15:0] enableRegistersin;
    wire [15:0] enableRegistersout;
    wire [15:0] bus;
    wire [15:0] temp;
    wire [15:0] myWire [19:0];
    wire [2:0] opcode;
    wire extern;

    control_unit control_signal (.clk(clk), .rst(rst), .instruction(instruction), .enableRegisterin(enableRegistersin), .enableRegisterout(enableRegistersout), .opcode(opcode), .extern(extern), .data(myWire[17]), .done(done));

    genvar i;
    generate 
        for (i = 0; i <= 13; i=i+1) begin: registerGeneration
            register16 RegIn (.clk(clk), .rst(rst), .enable(enableRegistersin[i]), .d(bus), .q(myWire[i]));
            tristate_buff RegOut (.enable(enableRegistersout[i]), .a(myWire[i]), .b(bus));
        end
    endgenerate

    ALU_v2 alu (.a(myWire[14]), .b(bus), .opcode(opcode), .y(myWire[15]), .rem(), .carryout(), .zero(), .overflow());

    register16 regA(.clk(clk), .rst(rst), .enable(enableRegistersin[14]), .d(bus), .q(myWire[14]));

    register16 regG(.clk(clk), .rst(rst), .enable(enableRegistersin[15]), .d(myWire[15]), .q(myWire[16]));

    tristate_buff regGout (.enable(enableRegistersout[15]), .a(myWire[16]), .b(bus));

    tristate_buff enableData (.enable(extern), .a(myWire[17]), .b(bus));

    // myWire[14] wire coming out of Reg A into ALU
    // myWire[15] wire coming out of ALU into Reg G
    // myWire[16] wire coming out of Reg G into tristate buffer G out
    // myWire[17] wire coming out of data into tristate buffer data
    // myWire[18] wire coming out of data from control unit to data module

    // enableRegistersin[14] enable R in for Reg A
    // enableRegistersin[15] enable R in for Reg G
    // enableRegistersout[15] enable R out for tristate buffer Reg G

endmodule