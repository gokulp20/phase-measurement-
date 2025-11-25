`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2025 10:56:21
// Design Name: 
// Module Name: phase_system_top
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


module phase_system_top(
  input  wire clk_s,
    input  wire clk1,
    input  wire clk2,
    input  wire reset,
    output wire phase_xor,
    output wire [15:0] duty_high,
    output wire [15:0] duty_low
);
    wire clk1_sync, clk2_sync;

    synchronizer u1(clk_s, clk1, clk1_sync);
    synchronizer u2(clk_s, clk2, clk2_sync);

    phase_detector u3(clk_s, clk1_sync, clk2_sync, phase_xor);

    duty_cycle_compute u4(clk_s, reset, phase_xor, duty_high, duty_low);

endmodule
