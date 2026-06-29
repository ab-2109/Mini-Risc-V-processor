`timescale 1ns / 1ps


module logical(
    input wire[31:0] op1,
    input wire[31:0] op2,
    input wire[2:0]  operation,
    output reg[31:0] outt
    );
   
    localparam
        OR = 3'd0, NOT=3'd1, AND=3'd2, NOR=3'd3, XOR=3'd4;
       
       always @(*) begin
       
        case(operation)
            OR: outt=(op1|op2);
            NOT: outt=~(op2);
            AND: outt=(op1&op2);
            NOR: outt=~(op1|op2);
            XOR: outt=(op1^op2);
        default: outt=32'dx;
        endcase
       end
       
endmodule
