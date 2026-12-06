`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 10:31:09
// Design Name: 
// Module Name: traffic_light_controller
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
module traffic_light_controller(
    input clk,reset,
    output reg A_red,A_yellow,A_green,B_red,B_yellow,B_green
    ); 
    // FSM state Declaration
    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;
    // internal register declaration
    reg [1:0] state;
    reg [1:0] next_state;
    reg [3:0] count;
    
    //sequential FSM Block
    always @(posedge clk or posedge reset) begin
      if (reset) begin
        state <= S0;
        count <= 0;
      end
      else begin
        if ((state == S0 && count == 9) ||
            (state == S1 && count == 2) ||
            (state == S2 && count == 9) ||
            (state == S3 && count == 2)) begin
             count <= 0;
             state <= next_state;
        end
        else begin
           count <= count + 1;
        end
      end 
    end
 // Next State logic
    always @(*) begin
       case (state)
          S0: next_state = S1;
          S1: next_state = S2;
          S2: next_state = S3;
          S3: next_state = S0;
          
          default: next_state = S0;
       endcase
    end
    // Traffic light output logic 
    always @(*) begin
    // Default:All lights oFF
       A_red    = 1'b0;
       A_yellow = 1'b0;
       A_green  = 1'b0;
       
       B_red    = 1'b0;
       B_yellow = 1'b0;
       B_green  = 1'b0;
       case (state)
       // State S0:Road A Green, Road B Red
          S0: begin
              A_green = 1'b1;
              B_red = 1'b1;
          end
          // State S1:Road A yellow, Road B Red
          S1: begin
              A_yellow = 1'b1;
              B_red = 1'b1;
          end
          // State S2:Road A red, Road B green
          S2: begin
              A_red = 1'b1;
              B_green = 1'b1;
          end
          // State S3:Road A red, Road B yellow
          S3: begin
              A_red = 1'b1;
              B_yellow = 1'b1;
          end
          // default saftey condition
          default: begin
              A_red = 1'b1;
              B_red = 1'b1;
          end
       endcase 
    end 
endmodule