module seq_detector(w, clk, rst, z);
    input w, clk, rst;
    output z;

    wire [3:0] current_state, next_state;
    wire zout;

    next_state ns_module(.w(w), .state(current_state), .next_state(next_state));
    my_reg state_register(.D(next_state), .clk(clk), .rst(rst), .Q(current_state));
    outsig output_signal(.clk(clk), .state(current_state), .z(zout));

    assign z = zout;

endmodule
