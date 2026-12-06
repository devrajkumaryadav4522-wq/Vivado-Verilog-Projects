`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 12:49:47
// Design Name: 
// Module Name: traffic_light_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module traffic_light_tb(  );
reg clk,reset;
wire A_red,A_yellow,A_green,B_red,B_yellow,B_green;

// Instantiate Design Module
traffic_light_controller uut (
.clk(clk),
.reset(reset),

.A_red(A_red),
.A_yellow(A_yellow),
.A_green(A_green),
.B_red(B_red),
.B_yellow(B_yellow),
.B_green(B_green)
);

// clock generation
initial begin
   clk = 0;
   forever #5 clk = ~clk;
end

// test sequence
initial begin 
   //initialize reset
   reset = 1;
   // release reset
   #20;
   reset = 0;
   // run simulation
   #300;
   // End simulation
   $finish;
end

// monitor outputs 
initial begin 
   $monitor("Time=%0t | A: R=%b Y=%b G=%b | B: R=%b Y=%b G=%b",$time, A_red, A_yellow, A_green, B_red, B_yellow, B_green);
end
endmodule
