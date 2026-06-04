module output_state (clk, state, instruction, Rin, Rout, opcode, extern, data, done);
    input clk;
    input [3:0] state;
    input [15:0] instruction;

    output wire [15:0] Rin, Rout; 
    output reg [2:0] opcode;
    output reg extern;
    output reg [15:0] data;
    output reg done;
    
    //data myData(.data_in(data), .data_out());

    reg [3:0] regin, regout;

    oneHot ins_reg_in(.select(regin), .out(Rin));
    oneHot ins_reg_out(.select(regout), .out(Rout)); // tristate buff

    initial begin
        regin = 4'b0000;
        regout = 4'b0000;
        opcode = 3'b000;
        extern = 1'b0;
        done = 1'b0;
    end

    always @(state) begin
        case(state)
            4'b0000: begin // enable off if state in reset
                regin = 4'b0000;
                regout = 4'b0000;
                extern = 1'b0;
                opcode = 3'b000;
                done = 1'b1;

            end
            4'b0001: begin // Load1 | Rx in, extern out
                regin = instruction[11:8];
                extern = 1'b0;
                opcode = 3'b000;
                done = 1'b1;
                
            end
            4'b0100: begin // Load2
                data = instruction;
                extern = 1'b1;
                opcode = 3'b000;
                done = 1'b0;
            end
            4'b0010: begin // Move | Rx in, Ry out
                regin = instruction[11:8];
                regout = instruction[7:4];
                extern = 1'b0;
                opcode = 3'b000;
                done = 1'b0;
            end
            4'b0011: begin // OPbegin | RA in, Rx out
                regin = 4'b1110; // RA
                regout = instruction[11:8]; // Rx
                extern = 1'b0;
                done = 1'b0;
            end
            4'b0101: begin // Add | RG in, Ry out, opcode 000
                regin = 4'b1111; // RG
                regout = instruction[7:4];
                opcode = 3'b000;
                extern = 1'b0;
                done = 1'b0;
            end
            4'b0110: begin // Sub | RG in, Ry out, opcode 001
                regin = 4'b1111; // RG
                regout = instruction[7:4]; // Ry
                opcode = 3'b001;
                extern = 1'b0;
                done = 1'b0;
            end

            4'b0111: begin // Div | RG in, Ry out, opcode 010
                regin = 4'b1111; // RG
                regout = instruction[7:4];
                opcode = 3'b010;
                extern = 1'b0;
                done = 1'b0;
            end
            4'b1000: begin // Multiply | RG in, Ry out, opcode 011
                regin = 4'b1111; // RG
                regout = instruction[7:4];
                opcode = 3'b011;
                extern = 1'b0;
                done = 1'b0;
            end
            4'b1001: begin // AND | RG in, Ry out, opcode 100
                regin = 4'b1111; // RG
                regout = instruction[7:4];
                opcode = 3'b100;
                extern = 1'b0;
                done = 1'b0;
            end
            4'b1010: begin // OR | RG in, Ry out, opcode 101
                regin = 4'b1111; // RG
                regout = instruction[7:4];
                opcode = 3'b101;
                extern = 1'b0;
                done = 1'b0;
            end
            4'b1011: begin // XOR | RG in, Ry out, opcode 110
                regin = 4'b1111; // RG
                regout = instruction[7:4];
                opcode = 3'b110;
                extern = 1'b0;
                done = 1'b0;
            end
            4'b1111: begin // OPend | RG out, Rx in
                regin = instruction[11:8];
                regout = 4'b1111; // RG
                extern = 1'b0;
                done = 1'b0;
            end
        endcase
    end
endmodule