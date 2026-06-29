`timescale 1ns / 1ps
module alu(
    input  wire [5:0]  ALUop,
    input  wire [31:0] op1,
    input  wire [31:0] op2,
    output wire        zero,
    output wire        overflow,
    output reg  [31:0] out
);


    localparam
        ADD  = 6'd0,   SUB  = 6'd1,
        AND  = 6'd2,   OR   = 6'd3,
        XOR  = 6'd4,   NOR  = 6'd5,
        NOT  = 6'd6,

        SL   = 6'd7,   SRL  = 6'd8,   SRA = 6'd9,
        INC  = 6'd10,  DEC  = 6'd11,

        SLT  = 6'd12,  SGT  = 6'd13,
        LUI  = 6'd14,  HAM  = 6'd15,

        ADDI = 6'd16,  SUBI = 6'd17,
        ANDI = 6'd18,  ORI  = 6'd19,
        XORI = 6'd20,  NORI = 6'd21,
        NOTI = 6'd22,

        SLI  = 6'd23,  SRLI = 6'd24,  SRAI = 6'd25,
        SLTI = 6'd26,  SGTI = 6'd27,
        LUII = 6'd28,  HAMI = 6'd29;

    wire [31:0] arith_out, logic_out, shift_out, cmp_out, lui_out, ham_out;
    wire ovf;

    // Arithmetic
    arithmetic arith_unit(
        .op1(op1),
        .op2(op2),
        .operation((ALUop==ADD || ALUop==ADDI) ? 2'd0 :
                   (ALUop==SUB || ALUop==SUBI) ? 2'd1 :
                   (ALUop==INC)                ? 2'd2 :
                   (ALUop==DEC)                ? 2'd3 : 2'd0),
        .out(arith_out),
        .overflow(ovf)
    );

    // Logical
    logical logic_unit(
        .op1(op1),
        .op2(op2),
        .operation((ALUop==AND||ALUop==ANDI)?3'd2 :
                   (ALUop==OR ||ALUop==ORI )?3'd0 :
                   (ALUop==XOR||ALUop==XORI)?3'd4 :
                   (ALUop==NOR||ALUop==NORI)?3'd3 :
                   (ALUop==NOT||ALUop==NOTI)?3'd1 : 3'd0),
        .outt(logic_out)
    );

    // Shifter
    shifter shft_unit(
        .a(op1),
        .b(op2),
        .operation((ALUop==SL ||ALUop==SLI )?2'b00 :
            (ALUop==SRL||ALUop==SRLI)?2'b01 :
            (ALUop==SRA||ALUop==SRAI)?2'b10 : 2'b00),
        .out(shift_out)
    );

    // Comparator
    comparator cmp_unit(
        .a(op1),
        .b(op2),
        .op((ALUop==SLT ||ALUop==SLTI)?2'b00 :
            (ALUop==SGT ||ALUop==SGTI)?2'b01 : 2'b00),
        .out(cmp_out)
    );

    lui lui_unit(.inp(op2), .out(lui_out));
    hamming ham_unit(.a(op2), .count(ham_out));

    always @(*) begin
        case(ALUop)
            ADD, ADDI,
            SUB, SUBI,
            INC, DEC:    out = arith_out;

            AND, ANDI, OR, ORI,
            XOR, XORI, NOR, NORI,
            NOT, NOTI:   out = logic_out;

            SL, SLI, SRL, SRLI, SRA, SRAI: out = shift_out;

            SLT, SLTI, SGT, SGTI: out = cmp_out;

            LUI, LUII:   out = lui_out;
            HAM, HAMI:   out = ham_out;

            default:     out = 32'd0;
        endcase
    end

    assign zero = (out == 32'd0);
    assign overflow = arith_ovf;

endmodule
