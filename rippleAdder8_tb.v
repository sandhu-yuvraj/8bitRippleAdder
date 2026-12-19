`timescale 1ns/1ps

module ripple_adder_8_tb;
    reg  [7:0] a, b;
    reg        cin;
    wire [7:0] sum;
    wire       cout;

    integer i;

    ripple_adder_8 dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    task check;
        input [7:0] test_a, test_b;
        input       test_cin;
        reg   [8:0] expected;

        begin
            a = test_a;
            b = test_b;
            cin = test_cin;

            // Calculate the expected answer in 9 bits to keep the carry.
            expected = {1'b0, a} + {1'b0, b} + {8'b0, cin};
            #10;

            if ({cout, sum} !== expected)
                $fatal(1, "FAIL: %0d + %0d + %0d expected %0d, got %0d",
                       a, b, cin, expected, {cout, sum});

            $display("PASS: %0d + %0d + %0d -> sum=%0d cout=%b",
                     a, b, cin, sum, cout);
        end
    endtask

    initial begin
        $dumpfile("rippleAdder8.vcd");
        $dumpvars(0, ripple_adder_8_tb);

        check(8'd0,   8'd0, 1'b0);  // Zero plus zero.
        check(8'd3,   8'd1, 1'b0);  // Carry stops at bit 2.
        check(8'd255, 8'd1, 1'b0);  // Carry reaches cout.
        check(8'd255, 8'd0, 1'b1);  // cin passes through all eight stages.

        for (i = 0; i < 10; i = i + 1) begin
            check($urandom_range(255, 0),
                  $urandom_range(255, 0),
                  $urandom_range(1, 0));
        end

        $display("PASS: All 14 tests passed.");
        $finish;
    end
endmodule