`timescale 1ns / 1ps


module comparator(
    input wire [31:0] a,
    input wire [31:0] b,
    input wire [1:0]  op,
    output reg [31:0] out
);
    localparam
        SLT = 2'b00, SGT=2'b01;
        
    always @(*) begin
        case(op)
            SLT: out = (a < b) ? 32'd1 : 32'd0;
            SGT: out = (a > b) ? 32'd1 : 32'd0;
            default: out = 32'd0;
        endcase
    end
endmodule
