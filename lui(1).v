`timescale 1ns / 1ps



module lui(
    input  wire [31:0] inp,
    output wire [31:0] out
);
    assign out = {inp[31:16], 16'd0};
endmodule

