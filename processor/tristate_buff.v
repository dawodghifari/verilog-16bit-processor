module tristate_buff (
    input [15:0] a,
    input enable,
    output reg [15:0] b
);

    always @ (enable or a) begin
        if (enable === 1'b1)
            b = a;
        else
            b = 16'bz;
    end
endmodule
