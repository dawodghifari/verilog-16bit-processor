module outsig(clk, state, z);
    input clk;
    input [3:0] state;
    output reg z;

    initial begin
        z = 1'b0;
    end

    always @(negedge clk) begin
        case(state)
            4'b0001: z <= 1'b0;
            4'b0010: z <= 1'b0;
            4'b0011: z <= 1'b0;
            4'b0100: z <= 1'b1;
            4'b0101: z <= 1'b0;
            4'b0110: z <= 1'b0;
            4'b0111: z <= 1'b0;
            4'b1000: z <= 1'b1;
            default: z <= 1'b0;
        endcase
    end
endmodule
