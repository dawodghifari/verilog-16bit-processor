module register16 (clk, rst, enable, d, q);
    input clk;
    input rst;
    input enable;
    input [15:0] d;
    output reg [15:0] q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 16'b0000_0000_0000_0000;
        else if (enable)
            q = d;
    end

endmodule
