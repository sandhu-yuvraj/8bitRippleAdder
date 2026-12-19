// tests all 8 cases

`timescale 1ns/1ps

module full_adder_tb;
    reg a, b, cin;
    wire sum, cout;

    integer i;
    reg [1:0] expected;

    full_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("fullAdder.vcd");
        $dumpvars(0, full_adder_tb);

        for (i = 0; i < 8; i = i + 1) begin
            // Use the three lowest bits of i as the inputs.
            {a, b, cin} = i[2:0];

            // Add the inputs as two-bit numbers to keep the carry.
            expected = {1'b0, a} + {1'b0, b} + {1'b0, cin};
            #10;

            if ({cout, sum} !== expected) begin
                $fatal(1, "FAIL: a=%b b=%b cin=%b expected=%b got=%b",
                       a, b, cin, expected, {cout, sum});
            end

            $display("a=%b b=%b cin=%b -> sum=%b cout=%b",
                     a, b, cin, sum, cout);
        end

        $display("PASS: All 8 full-adder cases worked.");
        $finish;
    end
endmodule