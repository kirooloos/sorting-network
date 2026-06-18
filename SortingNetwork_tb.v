/*
 * Testbench for SortingNetwork.
 * Loads 8 values, waits 6 clocks, prints sorted output.
 */

 
`timescale 1ns/1ps


module sortingnetwork_tb; 

    reg clock;
    reg reset;
	 
    reg  [8*8-1:0] in_data;
    wire [8*8-1:0] out_data;

    SortingNetwork #(.WIDTH(8)) dut ( 
	 
        .clock(clock),
        .reset(reset),
        .in_data(in_data),
        .out_data(out_data)
    );

    always #5 clock = ~clock;  

    task load; 
	 
        input [7:0] v0, v1, v2, v3, v4, v5, v6, v7;
		  
        begin
		     
            in_data[0*8 +: 8] = v0;
            in_data[1*8 +: 8] = v1;
            in_data[2*8 +: 8] = v2;
            in_data[3*8 +: 8] = v3;
            in_data[4*8 +: 8] = v4;
            in_data[5*8 +: 8] = v5;
            in_data[6*8 +: 8] = v6;
            in_data[7*8 +: 8] = v7;
				
        end
		  
    endtask

    task show;
	 
        begin
		  
            $display("out: %3d %3d %3d %3d %3d %3d %3d %3d", 
                out_data[0*8 +: 8], out_data[1*8 +: 8], 
                out_data[2*8 +: 8], out_data[3*8 +: 8], 
                out_data[4*8 +: 8], out_data[5*8 +: 8],
                out_data[6*8 +: 8], out_data[7*8 +: 8]);
        end
    endtask

    initial begin
	 
        clock = 0;
        reset = 1;
		  
        in_data = 0;
        #12 reset = 0;

        load(8'd50, 8'd10, 8'd80, 8'd30, 8'd70, 8'd20, 8'd60, 8'd40);
        #60;   // 6 clock cycles (pipeline depth)
        $display("test 1 in : 50 10 80 30 70 20 60 40");
        show();
		  

        load(8'd8, 8'd7, 8'd6, 8'd5, 8'd4, 8'd3, 8'd2, 8'd1);
        #60; 
        $display("test 2 in :  8  7  6  5  4  3  2  1"); 
        show();  
		  

        load(8'd5, 8'd5, 8'd5, 8'd5, 8'd5, 8'd5, 8'd5, 8'd5); 
        #60;
        $display("test 3 in :  5  5  5  5  5  5  5  5");  
        show();

        load(8'd1, 8'd2, 8'd3, 8'd4, 8'd5, 8'd6, 8'd7, 8'd8);
        #60;
        $display("test 4 in :  1  2  3  4  5  6  7  8"); 
        show();

        $finish; 
		  
		  
    end

	
endmodule
