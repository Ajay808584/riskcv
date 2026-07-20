module alu_control(
    input [1:0] ALUOp,
    input [2:0] funct3,
    input funct7,
    output reg [2:0] alu_ctrl
);

always @(*) begin
    case(ALUOp)

        // Load/Store
        2'b00:
            alu_ctrl = 3'b000;   // ADD

        // Branch
        2'b01:
            alu_ctrl = 3'b001;   // SUB

        // R-Type
        2'b10: begin
            case({funct7,funct3})

                4'b0000: alu_ctrl = 3'b000; // ADD
                4'b1000: alu_ctrl = 3'b001; // SUB
                4'b0111: alu_ctrl = 3'b010; // AND
                4'b0110: alu_ctrl = 3'b011; // OR
                4'b0100: alu_ctrl = 3'b100; // XOR

                default:
                    alu_ctrl = 3'b000;
            endcase
        end

        default:
            alu_ctrl = 3'b000;

    endcase
end

endmodule
