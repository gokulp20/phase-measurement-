`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2025 10:47:21
// Design Name: 
// Module Name: SYNCHRONIZER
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


module synchronizer(
 input  wire clk_s,
    input  wire async_in,
    output reg  sync_out
);
    reg ff1;
    always @(posedge clk_s) begin
        ff1     <= async_in;
        sync_out <= ff1;
    end
endmodule