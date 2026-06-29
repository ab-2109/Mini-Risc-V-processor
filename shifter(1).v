`timescale 1ns / 1ps



module shifter(
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire [1:0]  operation,
    output reg  [31:0] out
);
    wire [4:0] c;
    assign c = b[4:0];
    
    localparam
        SL = 2'b00, SRL=2'b01, SRA=2'b10;
    
    always @(*) begin
        case(operation)
            SL: out = a << c;
            SRL: out = a >> c;
            SRA: out = a >>> c;
            default: out = 32'd0;
        endcase
    end
endmodule
