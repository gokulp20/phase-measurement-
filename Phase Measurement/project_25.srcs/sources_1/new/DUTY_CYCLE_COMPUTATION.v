`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2025 10:49:52
// Design Name: 
// Module Name: DUTY_CYCLE_COMPUTATION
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


module DUTY_CYCLE_COMPUTATION(
 input CLK_SAMP, 
    input CLK1,     
    input RESET,
    output [31:0] HIGH_COUNT, 
    output [31:0] PERIOD_COUNT 
);

reg [31:0] high_cnt = 0;
reg [31:0] period_cnt = 0;
reg CLK1_prev = 0; 
always @(posedge CLK_SAMP) begin
    if (RESET) begin
        high_cnt <= 0;
        period_cnt <= 0;
    end else begin
       
        if (CLK1) begin
            high_cnt <= high_cnt + 1;
        end

        if (CLK1 & ~CLK1_prev) begin 
            period_cnt <= 1; 
            high_cnt <= 1;   
        end else if (~CLK1 & CLK1_prev) begin 
          
        end else if (period_cnt != 0) begin
        
            period_cnt <= period_cnt + 1;
        end
        
    end
    CLK1_prev <= CLK1;
end

assign HIGH_COUNT = high_cnt;
assign PERIOD_COUNT = period_cnt;

endmodule
