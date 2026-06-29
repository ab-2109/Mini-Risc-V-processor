`timescale 1ns / 1ps
module full_adder (
    input  a, b, cin,
    output sum, cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module rca (
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);
    wire [31:0] carry;

    full_adder fa0 (
        .a(a[0]), .b(b[0]), .cin(cin),
        .sum(sum[0]), .cout(carry[0])
    );

    genvar i;
    generate
        for (i = 1; i < 32; i = i + 1) begin : adder_chain
            full_adder fa (
                .a(a[i]), .b(b[i]), .cin(carry[i-1]),
                .sum(sum[i]), .cout(carry[i])
            );
        end
    endgenerate

    assign cout = carry[31];
endmodule

module subt (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] diff,
    output        cout
);
    wire [31:0] b_comp;
    assign b_comp = ~b;

    rca adder (
        .a(a),
        .b(b_comp),
        .cin(1'b1),
        .sum(diff),
        .cout(cout)
    );
endmodule

module incrementer (
    input  [31:0] a,
    output [31:0] result,
    output        cout
);
    rca inc (
        .a(a),
        .b(32'd1),
        .cin(1'b0),
        .sum(result),
        .cout(cout)
    );
endmodule

module decrementer (
    input  [31:0] a,
    output [31:0] result,
    output        cout
);
    subt dec (
        .a(a),
        .b(32'd1),
        .diff(result),
        .cout(cout)
    );
endmodule

module arithmetic(
    input  wire [31:0] op1,
    input  wire [31:0] op2,
    input  wire [1:0]  operation,
    output reg  [31:0] out,
    output reg         overflow
);
    localparam
        ADD = 2'd0, SUB = 2'd1, INC = 2'd2, DEC = 2'd3;

    wire [31:0] add_res, sub_res, inc_res, dec_res;
    wire add_cout, sub_cout, inc_cout, dec_cout;

    rca _add (
        .a(op1), .b(op2), .cin(1'b0),
        .sum(add_res), .cout(add_cout)
    );

    subt _sub (
        .a(op1), .b(op2),
        .diff(sub_res), .cout(sub_cout)
    );

    incrementer _inc (
        .a(op1), .result(inc_res), .cout(inc_cout)
    );

    decrementer _dec (
        .a(op1), .result(dec_res), .cout(dec_cout)
    );

    always @(*) begin
        case (operation)
            ADD: begin out = add_res; overflow = add_cout; end
            SUB: begin out = sub_res; overflow = sub_cout; end
            INC: begin out = inc_res; overflow = inc_cout; end
            DEC: begin out = dec_res; overflow = dec_cout; end
            default: begin out = 32'd0; overflow = 1'b0; end
        endcase
    end
endmodule
