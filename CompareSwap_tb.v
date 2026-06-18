/*
 * Testbench for CompareSwap.
 * Exercises a, b and prints low/high.
 */

`timescale 1ns/1ps

module CompareSwap_tb;

    reg  [7:0] a;
    reg  [7:0] b;
    wire [7:0] low;
    wire [7:0] high;

    CompareSwap #(.WIDTH(8)) dut (
        .a(a),
        .b(b),
        .low(low),
        .high(high)
    );

    initial begin
        a = 3; b = 7;
        #10;
        $display("a=%d b=%d  low=%d high=%d", a, b, low, high);

        a = 9; b = 2;
        #10;
        $display("a=%d b=%d  low=%d high=%d", a, b, low, high);

        a = 5; b = 5;
        #10;
        $display("a=%d b=%d  low=%d high=%d", a, b, low, high);

        a = 0; b = 255;
        #10;
        $display("a=%d b=%d  low=%d high=%d", a, b, low, high);

        $finish;
    end

endmodule