/*
 * SortingNetworkTop
 * ----------------
 * By: Kyrollos Caras 
 * For: University of Leeds
 * Date: 17th June 2026
 *
 * Description
 * ----------- 
 *
 *   set SW[7:0], press KEY[1] to store into next slot 
 *   repeat until 8 slots filled (LEDR[2:0] shows the slot) 
 *   network sorts continuously
 *   HEX1,0 = smallest   HEX3,2 = middle   HEX5,4 = largest 
 */

 module SortingNetworkTop (  
 
 
 input  CLOCK_50, 
 
 input  [9:0] SW,
 input  [3:0] KEY,
 
 output [6:0] HEX0,  
 output [6:0] HEX1,
 output [6:0] HEX2, 
 output [6:0] HEX3, 
 output [6:0] HEX4, 
 output [6:0] HEX5, 
 
 output [9:0] LEDR
 
 );
 
 wire reset = ~KEY[0]; 
 wire load  = ~KEY[1];
  
 wire [8*8-1:0] buffer_data; 
 wire [2:0] slot_index;
 
 SampleBuffer #(.WIDTH(8)) buf_inst (  
 
    .clock(CLOCK_50), 
    .reset(reset),
    .load(load), 
    .value(SW[7:0]),
    .out_data(buffer_data),
    .index(slot_index) 
 );
 
 
 wire [8*8-1:0] sorted_data;
 
 SortingNetwork #(.WIDTH(8)) sort_inst (  
 
    .clock(CLOCK_50), 
    .reset(reset),
    .in_data(buffer_data),
    .out_data(sorted_data)
	 
 );

 
 wire [7:0] val_min = sorted_data[0*8 +: 8];
 wire [7:0] val_mid = sorted_data[3*8 +: 8];
 wire [7:0] val_max = sorted_data[7*8 +: 8]; 
 
 
 SevenSegDriver h0 (.value(val_min[3:0]), .seg(HEX0)); 
 SevenSegDriver h1 (.value(val_min[7:4]), .seg(HEX1));
 SevenSegDriver h2 (.value(val_mid[3:0]), .seg(HEX2));
 SevenSegDriver h3 (.value(val_mid[7:4]), .seg(HEX3));  
 SevenSegDriver h4 (.value(val_max[3:0]), .seg(HEX4));
 SevenSegDriver h5 (.value(val_max[7:4]), .seg(HEX5)); 
 
 
 assign LEDR[2:0] = slot_index;
 assign LEDR[9:3] = 7'b0000000;
 
 endmodule
 