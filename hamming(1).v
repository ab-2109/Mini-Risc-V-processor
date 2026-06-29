`timescale 1ns / 1ps


module hamming(
    input wire [31:0] a,
    output reg [31:0] count
);
    integer i;
    always @(*) begin
        count = 0;
        for(i=0; i<32; i=i+1)
            count = count + a[i];
    end
endmodule

