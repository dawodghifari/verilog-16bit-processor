module output_state_tb;
    // Inputs
    reg [3:0] state;
    reg [15:0] instruction;

    // Outputs
    wire [15:0] Rin;
    wire [15:0] Rout;
    wire [2:0] opcode;
    wire extern;

    // Instantiate the Unit Under Test (UUT)
    output_state uut (.state(state), .instruction(instruction), .Rin(Rin), .Rout(Rout), .opcode(opcode), .extern(extern));

    initial begin
        $dumpfile("output_state_tb.vcd");
        $dumpvars(0, output_state_tb);
    end


    initial begin
        // Initialize Inputs
        state = 0;
        instruction = 0;

        // Wait for the global reset to finish
        #20;
        
        // Apply different test vectors
        // Test Load | Rx in, extern out
        state = 4'b0001; instruction = 16'b0000_0001_0000_0000;
        #10;

        // Test Move | Rx in, Ry out
        state = 4'b0010; instruction = 16'b0001_0001_0010_0000;
        #10

        // Test OPbegin | RA in, Rx out
        state = 4'b0011; instruction = 16'b0010_0001_0000_0000;
        #10;

        // Test Add | RG in, Ry out, addsub 0
        state = 4'b0101; instruction = 16'b0010_0010_0001_0000;
        #10;

        // Test Sub | RG in, Ry out, addsub 1
        state = 4'b0110; instruction = 16'b0011_0011_0001_0000;
        #10;

        // Test Div | RG out, Ry out
        state = 4'b0111; instruction = 16'b0100_0100_0001_0000; // Rx = 4
        #10;

        // Test Multiply | RG out, Ry out
        state = 4'b1000; instruction = 16'b0101_0101_0001_0000; // Rx = 5


        $finish;
    end
endmodule


