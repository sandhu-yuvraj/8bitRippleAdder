module full_adder (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    wire p;
    wire c1;
    wire c2;

    assign p    = a ^ b;
    assign c1   = a & b;
    assign sum  = p ^ cin;
    assign c2   = p & cin;
    assign cout = c1 | c2;
endmodule