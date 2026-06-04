module next_state(w, state, next_state);
    input w;
    input [3:0] state;
    output reg [3:0] next_state;

    wire [4:0] temp;

    assign temp = {w, state};

    always @(*) begin
        case (temp)
            5'b00000: next_state <= 4'b0001;
            5'b00001: next_state <= 4'b0010;
            5'b00010: next_state <= 4'b0011;
            5'b00011: next_state <= 4'b0100;
            5'b00100: next_state <= 4'b0100;
            5'b00101: next_state <= 4'b0001;
            5'b00110: next_state <= 4'b0001;
            5'b00111: next_state <= 4'b0001;
            5'b01000: next_state <= 4'b0001;
            
            5'b10000: next_state <= 4'b0101;
            5'b10001: next_state <= 4'b0101;
            5'b10010: next_state <= 4'b0101;
            5'b10011: next_state <= 4'b0101;
            5'b10100: next_state <= 4'b0101;
            5'b10101: next_state <= 4'b0110;
            5'b10110: next_state <= 4'b0111;
            5'b10111: next_state <= 4'b1000;
            5'b11000: next_state <= 4'b1000;
            default: next_state <= 4'b0000;
        endcase
    end
endmodule
