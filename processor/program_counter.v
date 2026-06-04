module program_counter(done, enable, rst, branch, k, clk, address);
    input done, enable, rst;
    input [1:0] branch;
    input [9:0] k;
    input clk;
    output reg [9:0] address;

    initial begin
        address = 10'b0000000000;
    end

    always @(negedge clk or posedge rst) begin
        if (rst == 1'b1)
            address <= 10'b0000000000;
        else if (done == 1'b1) begin
            if (branch == 2'b00)
                address <= address + 1'b1;
            // else if (branch == 2'b01)
            //     address <= address + k;
            // else if (branch == 2'b10)
            //     address <= k;
        end
    end
endmodule

// module program_counter(done, enable, rst, branch, k, clk, address);
//     input done, enable, rst;
//     input [1:0] branch;
//     input [9:0] k;
//     input clk;
//     output reg [9:0] address;

//     reg prev_done;

//     initial begin
//         address = 10'b0000000000;
//         prev_done = 1'b0;
//     end

//     always @(negedge clk) begin
//         if (rst == 1'b1) begin
//             address <= 10'b0000000000;
//             prev_done <= 1'b0;
//         end else begin
//             if (enable == 1'b1 && (done == 1'b0 || (prev_done == 1'b1 && done == 1'b1))) begin
//                 if (branch == 2'b00)
//                     address <= address + 1'b1;
//                 else if (branch == 2'b01)
//                     address <= address + k;
//                 else if (branch == 2'b10)
//                     address <= k;
//             end
//             prev_done <= done;
//         end
//     end
// endmodule

