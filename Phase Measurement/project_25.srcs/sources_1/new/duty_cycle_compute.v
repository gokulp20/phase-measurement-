`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2025 10:55:24
// Design Name: 
// Module Name: duty_cycle_compute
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


module duty_cycle_compute(
    input  wire clk_s,
    input  wire reset,
    input  wire signal_in,
    output reg  [15:0] high_count,
    output reg  [15:0] low_count
);
    always @(posedge clk_s or posedge reset) begin
        if (reset) begin
            high_count <= 0;
            low_count  <= 0;
        end else begin
            if (signal_in)
                high_count <= high_count + 1;
            else
                low_count <= low_count + 1;
        end
    end
endmodule
