`timescale 1ns / 1ps

module alu_tb;

    reg [5:0] ALUop;
    reg [31:0] operand1, operand2;
    wire zero, overflow;
    wire [31:0] out;

    // Instantiate ALU
    alu uut (
        .ALUop(ALUop),
        .operand1(operand1),
        .operand2(operand2),
        .zero(zero),
        .overflow(overflow),
        .out(out)
    );

    // Copy ALU opcodes for readability
    localparam
        ADD=6'd0, SUB=6'd1, AND=6'd2, OR=6'd3, XOR=6'd4, NOR=6'd5, NOT=6'd6,
        SL=6'd7, SRL=6'd8, SRA=6'd9, INC=6'd10, DEC=6'd11,
        SLT=6'd12, SGT=6'd13, LUI=6'd14, HAM=6'd15;

    initial begin

        
        ALUop = ADD; operand1 = 32'd2; operand2 = 32'd3; #10;
        $display("ADDITION: %d + %d = %d", operand1, operand2, out);

        ALUop = SUB; operand1 = 32'd67; operand2 = 32'd18; #10;
        $display("SUBTRACTION: %d - %d = %d", operand1, operand2, out);

        ALUop = INC; operand1 = 32'd99; operand2 = 32'd0; #10;
        $display("INCREMENT: %d -> %d", operand1, out);

        ALUop = DEC; operand1 = 32'd101; operand2 = 32'd0; #10;
        $display("DECREMENT: %d -> %d", operand1, out);

        ALUop = AND; operand1 = 32'hF0F0F0F0; operand2 = 32'h0FF0EFF0; #10;
        $display("Logical AND: %h & %h = %h", operand1, operand2, out);

        ALUop = OR; operand1 = 32'h16740FF0; operand2 = 32'h0000FFFF; #10;
        $display("Logical OR: %h | %h = %h", operand1, operand2, out);

        ALUop = XOR; operand1 = 32'hAAAA5555; operand2 = 32'h12345678; #10;
        $display("Logical XOR: %h ^ %h = %h", operand1, operand2, out);

        ALUop = NOR; operand1 = 32'hFFFF0E0E; operand2 = 32'h0E0EFFFF; #10;
        $display("Logical NOR: ~(%h | %h) = %h", operand1, operand2, out);

        ALUop = NOT; operand1 = 32'd0; operand2 = 32'hFFFFFFFF; #10;
        $display("Logical NOT: ~%h = %h", operand2, out);


        ALUop = SL; operand1 = 32'h110000001; operand2 = 32'd4; #10;
        $display("Shift left: %h << %d = %h", operand1, operand2, out);

        ALUop = SRL; operand1 = 32'hF0000011; operand2 = 32'd12; #10;
        $display("Shift right: %h >> %d = %h", operand1, operand2, out);

        ALUop = SRA; operand1 = 32'hF0101010; operand2 = 32'd4; #10;
        $display("Shift right arithmetic: %h >>> %d = %h", operand1, operand2, out);


        ALUop = SLT; operand1 = 32'd5; operand2 = 32'd11; #10;
        $display("Set less than: %d < %d -> %d", operand1, operand2, out);

        ALUop = SGT; operand1 = 32'd15; operand2 = 32'd16; #10;
        $display("Set greater than: %d > %d -> %d", operand1, operand2, out);


        ALUop = LUI; operand2 = 32'hBd25C78F; operand1 = 32'd0; #10;
        $display("LUI(Load upper immediate): %h -> %h", operand2, out);

        // HAM
        ALUop = HAM; operand2 = 32'hF0FFF0F1; operand1 = 32'd0; #10;
        $display("HAMMING: Number of 1's(%h) = %d", operand2, out);


        $stop;
    end

endmodule
