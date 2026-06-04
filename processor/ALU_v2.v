module ALU_v2 (a, b, opcode, y, rem, carryout, zero, overflow);
    input [15:0] a;          // First operand
    input [15:0] b;          // Second operand
    input [2:0] opcode;      // Operation selector
    output reg [15:0] y;     // Result of the operation
    output reg [15:0] rem;   // Remainder of division
    output reg carryout;     // Carry-out for addition, borrow for subtraction
    output reg zero;         // Zero flag
    output reg overflow;      // Overflow flag

    wire [15:0] b_neg;       // Two's complement of B for subtraction
    wire [16:0] add_result;  // Result of addition or subtraction with carry/borrow
    wire [31:0] mult_result; // Result of multiplication
    wire [15:0] div_result;  // Result of division (quotient)
    wire [15:0] mod_result;  // Result of division (remainder)

    // Compute two's complement of B
    assign b_neg = ~b + 1;

    // Perform addition or subtraction based on opcode
    assign add_result = (opcode == 3'b000) ? (a + b) : 
                        (opcode == 3'b001) ? (a + b_neg) : 
                        17'b0;

    // Perform multiplication
    assign mult_result = a * b;

    // Perform division and modulus
    assign div_result = a / b;
    assign mod_result = a % b;

    always @(*) begin
        case (opcode)
            3'b000: begin // Addition
                y = add_result[15:0];
                carryout = add_result[16];
                overflow = (a[15] == b[15]) && (y[15] != a[15]);
            end
            3'b001: begin // Subtraction
                y = add_result[15:0];
                carryout = add_result[16];
                overflow = (a[15] != b[15]) && (y[15] != a[15]);
            end
            3'b010: begin // Division
                y = div_result;
                rem = mod_result;
                carryout = 0;
                overflow = 0;
            end
            3'b011: begin // Multiplication
                y = mult_result[15:0];
                carryout = 0;
                overflow = |mult_result[31:16]; // Check if upper 16 bits are not zero
            end
            3'b100: begin // Bitwise AND
                y = a & b;
                carryout = 0;
                overflow = 0;
            end
            3'b101: begin // Bitwise OR
                y = a | b;
                carryout = 0;
                overflow = 0;
            end
            3'b110: begin // Bitwise XOR
                y = a ^ b;
                carryout = 0;
                overflow = 0;
            end
            3'b111: begin // Future operation (currently empty)
                y = 16'b0;
                rem = 16'b0;
                carryout = 0;
                overflow = 0;
            end
            default: begin
                y = 16'b0;
                rem = 16'b0;
                carryout = 0;
                overflow = 0;
            end
        endcase
        zero = (y == 16'b0); // Zero flag
    end

endmodule
