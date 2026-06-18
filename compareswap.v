/*
 * CompareSwap
 * ----------------
 * By: Kyrollos Caras
 * For: University of Leeds
 * Date: 7th June 2026
 *
 * Description
 * -----------
 * A  compare-swap module the basic building block of a sorting network.
 * Takes two unsigned values and outputs the smaller on 'low' and the larger.
 */
 
module CompareSwap #(parameter WIDTH = 8) (

    input  [WIDTH-1:0] a,     // first input
    input  [WIDTH-1:0] b,     // second input
    output [WIDTH-1:0] low,   // smaller of a, b
    output [WIDTH-1:0] high   // larger of a, b
	 
	 
	 
);



assign low  = (a > b) ? b : a;   // smaller value
assign high = (a > b) ? a : b;   // larger value
	 
	 
	 
endmodule