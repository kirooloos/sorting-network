/*
 * SortingNetwork
 * ----------------
 * By: Kyrollos Caras
 * For: University of Leeds
 * Date: 17th June 2026
 *
 * Description
 * -----------
 * An 8 input sorting network made of compareswap blocks.
 * Uses the Batcher pattern, 19 compareswaps in 6 stages.
 * A pipeline register after each stage so latency is fixed at 6 clocks.
 */

 
 
 module SortingNetwork #(parameter WIDTH = 8) ( 
 
 
 input clock,
 input reset,
 
 
 input  [8*WIDTH-1:0] in_data,
 output [8*WIDTH-1:0] out_data
 
 
 );
 
 wire [WIDTH-1:0] in0 = in_data[0*WIDTH +: WIDTH];
 wire [WIDTH-1:0] in1 = in_data[1*WIDTH +: WIDTH];
 wire [WIDTH-1:0] in2 = in_data[2*WIDTH +: WIDTH];
 wire [WIDTH-1:0] in3 = in_data[3*WIDTH +: WIDTH];
 wire [WIDTH-1:0] in4 = in_data[4*WIDTH +: WIDTH];
 wire [WIDTH-1:0] in5 = in_data[5*WIDTH +: WIDTH];
 wire [WIDTH-1:0] in6 = in_data[6*WIDTH +: WIDTH];
 wire [WIDTH-1:0] in7 = in_data[7*WIDTH +: WIDTH];
 
 
 reg [WIDTH-1:0] s1 [0:7];
 reg [WIDTH-1:0] s2 [0:7];
 reg [WIDTH-1:0] s3 [0:7];
 reg [WIDTH-1:0] s4 [0:7];
 reg [WIDTH-1:0] s5 [0:7];
 reg [WIDTH-1:0] s6 [0:7];
 
 
 
 // Stage 1 : (0,1)(2,3)(4,5)(6,7)
 wire [WIDTH-1:0] w1 [0:7];
 
 CompareSwap #(WIDTH) c1_0 (.a(in0), .b(in1), .low(w1[0]), .high(w1[1]));
 CompareSwap #(WIDTH) c1_1 (.a(in2), .b(in3), .low(w1[2]), .high(w1[3]));
 CompareSwap #(WIDTH) c1_2 (.a(in4), .b(in5), .low(w1[4]), .high(w1[5]));
 CompareSwap #(WIDTH) c1_3 (.a(in6), .b(in7), .low(w1[6]), .high(w1[7]));
 
 
 // Stage 2 : (0,2)(1,3)(4,6)(5,7)
 wire [WIDTH-1:0] w2 [0:7];
 
 CompareSwap #(WIDTH) c2_0 (.a(s1[0]), .b(s1[2]), .low(w2[0]), .high(w2[2]));
 CompareSwap #(WIDTH) c2_1 (.a(s1[1]), .b(s1[3]), .low(w2[1]), .high(w2[3]));
 CompareSwap #(WIDTH) c2_2 (.a(s1[4]), .b(s1[6]), .low(w2[4]), .high(w2[6]));
 CompareSwap #(WIDTH) c2_3 (.a(s1[5]), .b(s1[7]), .low(w2[5]), .high(w2[7]));
 
 
 // Stage 3 : (1,2)(5,6)
 wire [WIDTH-1:0] w3 [0:7];
 
 assign w3[0] = s2[0];
 assign w3[3] = s2[3];
 assign w3[4] = s2[4];
 assign w3[7] = s2[7];
 
 CompareSwap #(WIDTH) c3_0 (.a(s2[1]), .b(s2[2]), .low(w3[1]), .high(w3[2]));
 CompareSwap #(WIDTH) c3_1 (.a(s2[5]), .b(s2[6]), .low(w3[5]), .high(w3[6]));
 
 
 // Stage 4 : (0,4)(1,5)(2,6)(3,7)
 wire [WIDTH-1:0] w4 [0:7];
 
 CompareSwap #(WIDTH) c4_0 (.a(s3[0]), .b(s3[4]), .low(w4[0]), .high(w4[4]));
 CompareSwap #(WIDTH) c4_1 (.a(s3[1]), .b(s3[5]), .low(w4[1]), .high(w4[5]));
 CompareSwap #(WIDTH) c4_2 (.a(s3[2]), .b(s3[6]), .low(w4[2]), .high(w4[6]));
 CompareSwap #(WIDTH) c4_3 (.a(s3[3]), .b(s3[7]), .low(w4[3]), .high(w4[7]));
 
 
 // Stage 5 : (2,4)(3,5)
 wire [WIDTH-1:0] w5 [0:7];
 
 assign w5[0] = s4[0];
 assign w5[1] = s4[1];
 assign w5[6] = s4[6];
 assign w5[7] = s4[7];
 
 CompareSwap #(WIDTH) c5_0 (.a(s4[2]), .b(s4[4]), .low(w5[2]), .high(w5[4]));
 CompareSwap #(WIDTH) c5_1 (.a(s4[3]), .b(s4[5]), .low(w5[3]), .high(w5[5]));
 
 
 // Stage 6 : (1,2)(3,4)(5,6)
 wire [WIDTH-1:0] w6 [0:7];
 
 assign w6[0] = s5[0];
 assign w6[7] = s5[7];
 
 CompareSwap #(WIDTH) c6_0 (.a(s5[1]), .b(s5[2]), .low(w6[1]), .high(w6[2]));
 CompareSwap #(WIDTH) c6_1 (.a(s5[3]), .b(s5[4]), .low(w6[3]), .high(w6[4]));
 CompareSwap #(WIDTH) c6_2 (.a(s5[5]), .b(s5[6]), .low(w6[5]), .high(w6[6]));
 
 
 
 always @(posedge clock or posedge reset) begin
 
    if (reset) begin
	 
        s1[0] <= 0; s1[1] <= 0; s1[2] <= 0; s1[3] <= 0;
        s1[4] <= 0; s1[5] <= 0; s1[6] <= 0; s1[7] <= 0;
        s2[0] <= 0; s2[1] <= 0; s2[2] <= 0; s2[3] <= 0;
        s2[4] <= 0; s2[5] <= 0; s2[6] <= 0; s2[7] <= 0;
        s3[0] <= 0; s3[1] <= 0; s3[2] <= 0; s3[3] <= 0;
        s3[4] <= 0; s3[5] <= 0; s3[6] <= 0; s3[7] <= 0;
        s4[0] <= 0; s4[1] <= 0; s4[2] <= 0; s4[3] <= 0;
        s4[4] <= 0; s4[5] <= 0; s4[6] <= 0; s4[7] <= 0;
        s5[0] <= 0; s5[1] <= 0; s5[2] <= 0; s5[3] <= 0;
        s5[4] <= 0; s5[5] <= 0; s5[6] <= 0; s5[7] <= 0;
        s6[0] <= 0; s6[1] <= 0; s6[2] <= 0; s6[3] <= 0;
        s6[4] <= 0; s6[5] <= 0; s6[6] <= 0; s6[7] <= 0;
		  
    end else begin
	 
        s1[0] <= w1[0]; s1[1] <= w1[1]; s1[2] <= w1[2]; s1[3] <= w1[3];
        s1[4] <= w1[4]; s1[5] <= w1[5]; s1[6] <= w1[6]; s1[7] <= w1[7];
        s2[0] <= w2[0]; s2[1] <= w2[1]; s2[2] <= w2[2]; s2[3] <= w2[3];
        s2[4] <= w2[4]; s2[5] <= w2[5]; s2[6] <= w2[6]; s2[7] <= w2[7];
        s3[0] <= w3[0]; s3[1] <= w3[1]; s3[2] <= w3[2]; s3[3] <= w3[3];
        s3[4] <= w3[4]; s3[5] <= w3[5]; s3[6] <= w3[6]; s3[7] <= w3[7];
        s4[0] <= w4[0]; s4[1] <= w4[1]; s4[2] <= w4[2]; s4[3] <= w4[3];
        s4[4] <= w4[4]; s4[5] <= w4[5]; s4[6] <= w4[6]; s4[7] <= w4[7];
        s5[0] <= w5[0]; s5[1] <= w5[1]; s5[2] <= w5[2]; s5[3] <= w5[3];
        s5[4] <= w5[4]; s5[5] <= w5[5]; s5[6] <= w5[6]; s5[7] <= w5[7];
        s6[0] <= w6[0]; s6[1] <= w6[1]; s6[2] <= w6[2]; s6[3] <= w6[3];
        s6[4] <= w6[4]; s6[5] <= w6[5]; s6[6] <= w6[6]; s6[7] <= w6[7];
		  
    end
 end
 
 // pack sorted values into output bus
 
 assign out_data[0*WIDTH +: WIDTH] = s6[0];
 assign out_data[1*WIDTH +: WIDTH] = s6[1];
 assign out_data[2*WIDTH +: WIDTH] = s6[2];
 assign out_data[3*WIDTH +: WIDTH] = s6[3];
 assign out_data[4*WIDTH +: WIDTH] = s6[4];
 assign out_data[5*WIDTH +: WIDTH] = s6[5];
 assign out_data[6*WIDTH +: WIDTH] = s6[6];
 assign out_data[7*WIDTH +: WIDTH] = s6[7];
 
 endmodule
 