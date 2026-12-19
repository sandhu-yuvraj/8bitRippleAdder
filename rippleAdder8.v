module ripple_adder_8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    output wire [7:0] sum,
    output wire       cout
);
    wire [8:0] carry;

    assign carry[0] = cin;
    assign cout = carry[8];

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : stage
            full_adder fa (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i]),
                .sum(sum[i]),
                .cout(carry[i + 1])
            );
        end
    endgenerate
endmodule