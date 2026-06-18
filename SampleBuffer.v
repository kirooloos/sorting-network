/*
 * SampleBuffer
 * ----------------
 * By: Kyrollos Caras
 * For: University of Leeds
 * Date: 17th June 2026
 *
 * SampleBuffer
 * Loads one value at a time into slots 0..7 (wrap around).
 * Outputs the 8 stored values as a flat bus.
 */
 
 
 
 module SampleBuffer #(parameter WIDTH = 8) (
 
 
 
 input clock, 
 input reset, 
 
 
 input load,
 input [WIDTH-1:0] value,  
  
 output [8*WIDTH-1:0] out_data, 
 output reg [2:0] index 
  
 

 );
 
 
 reg [WIDTH-1:0] slots [0:7]; 
 
 
 always @(posedge clock or posedge reset) begin 
 
    if (reset) begin 
	 
        index <= 3'd0;
		  
        slots[0] <= 0;
        slots[1] <= 0; 
        slots[2] <= 0;  
        slots[3] <= 0; 
        slots[4] <= 0;
        slots[5] <= 0;
        slots[6] <= 0;  
        slots[7] <= 0;
		  
    end else begin
	 
        if (load) begin
		   
            slots[index] <= value; 
            index <= index + 1'b1; 
				
        end
    end
 end
 
 
 assign out_data[0*WIDTH +: WIDTH] = slots[0];  
 assign out_data[1*WIDTH +: WIDTH] = slots[1];
 assign out_data[2*WIDTH +: WIDTH] = slots[2];
 assign out_data[3*WIDTH +: WIDTH] = slots[3]; 
 assign out_data[4*WIDTH +: WIDTH] = slots[4];
 assign out_data[5*WIDTH +: WIDTH] = slots[5]; 
 assign out_data[6*WIDTH +: WIDTH] = slots[6];
 assign out_data[7*WIDTH +: WIDTH] = slots[7];
 
 endmodule
 