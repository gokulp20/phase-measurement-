`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2025 10:49:07
// Design Name: 
// Module Name: PHASE_DETECTOR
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


module phase_detector(
 input  wire clk_s,
    input  wire clk1_sync,
    input  wire clk2_sync,
    output reg  phase_out
);
    wire xor_out = clk1_sync ^ clk2_sync;
    always @(posedge clk_s)
        phase_out <= xor_out;
endmodule
