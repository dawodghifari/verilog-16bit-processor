module next_state (instruction, current_state, next_state);

    input [15:0] instruction;
    input [3:0] current_state;
    output reg [3:0] next_state;

    wire [3:0] temp1;
    assign temp1 = instruction[15:12];

    always @(instruction or current_state) begin
        case(current_state)
            4'b0000: begin // Reset
                if (temp1 == 4'b0000)
                    next_state <= 4'b0001; // Reset -> Load1
                else
                    case (temp1)
                        4'b0001: next_state <= 4'b0010; // Move
                        4'b0010: next_state <= 4'b0011; // Add to OPbegin
                        4'b0011: next_state <= 4'b0011; // Sub to OPbegin
                        4'b0100: next_state <= 4'b0011; // Div to OPbegin
                        4'b0101: next_state <= 4'b0011; // Multiply to OPbegin
                        4'b0110: next_state <= 4'b0011; // AND to OPbegin
                        4'b0111: next_state <= 4'b0011; // OR to OPbegin
                        4'b1000: next_state <= 4'b0011; // XOR to OPbegin
                        default: next_state <= 4'b0000; // Default -> Reset
                    endcase
            end
            
            4'b0001: next_state <= 4'b0100; // Load1 -> Load2
            4'b0100: next_state <= 4'b0000; // Load2 -> Reset
            4'b0010: next_state <= 4'b0000; // Move -> Reset
            4'b0011: begin // OPbegin
                case (temp1)
                    4'b0010: next_state <= 4'b0101; // Add
                    4'b0011: next_state <= 4'b0110; // Sub
                    4'b0100: next_state <= 4'b0111; // Div
                    4'b0101: next_state <= 4'b1000; // Multiply
                    4'b0110: next_state <= 4'b1001; // AND
                    4'b0111: next_state <= 4'b1010; // OR
                    4'b1000: next_state <= 4'b1011; // XOR
                    default: next_state <= 4'b0000; // Default -> Reset
                endcase
            end
            4'b0101: next_state <= 4'b1111; // Add -> OPend
            4'b0110: next_state <= 4'b1111; // Sub -> OPend
            4'b0111: next_state <= 4'b1111; // Div -> OPend
            4'b1000: next_state <= 4'b1111; // Multiply -> OPend
            4'b1001: next_state <= 4'b1111; // AND -> OPend
            4'b1010: next_state <= 4'b1111; // OR -> OPend
            4'b1011: next_state <= 4'b1111; // XOR -> OPend

            4'b1111: next_state <= 4'b0000; // OPend -> Reset
            default: next_state <= 4'b0000; // Default -> Reset
        endcase
    end
endmodule
