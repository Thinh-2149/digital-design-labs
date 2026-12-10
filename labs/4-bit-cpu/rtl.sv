`default_nettype none
module circuit (
    input  wire       clk, reset, step,
    input  wire [7:0] instruction,
    output reg  [3:0] pc, accumulator,
    output wire       zero,
    output reg        halted
);
    localparam [3:0] LDI = 0, ADD = 1, SUB = 2, JMP = 3, JZ = 4, HLT = 15;
    wire [3:0] opcode = instruction[7:4];
    wire [3:0] operand = instruction[3:0];
    wire [3:0] alu_result;
    wire [2:0] alu_op = opcode == SUB ? 3'b001 : 3'b000;

    alu4 arithmetic_unit (
        .a(accumulator), .b(operand), .op(alu_op), .y(alu_result),
        .zero(), .carry(), .borrow(), .overflow(), .carry_chain()
    );
    assign zero = accumulator == 4'd0;

    always @(posedge clk) begin
        if (reset) begin
            pc <= 0;
            accumulator <= 0;
            halted <= 0;
        end else if (step && !halted) begin
            case (opcode)
                LDI: begin accumulator <= operand; pc <= pc + 1'b1; end
                ADD, SUB: begin accumulator <= alu_result; pc <= pc + 1'b1; end
                JMP: pc <= operand;
                JZ: pc <= zero ? operand : pc + 1'b1;
                HLT: halted <= 1;
                default: halted <= 1;
            endcase
        end
    end
endmodule
`default_nettype wire
