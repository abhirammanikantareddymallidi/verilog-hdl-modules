`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.09.2026 16:58:12
// Design Name: 
// Module Name: sram_1bit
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


module sram_1bit(
    input BL,
    input WL,
    input BLB,
    output reg Q,
    output reg QB
);

always @(*) begin
    if (WL) begin
        Q  = BL;
        QB = BLB;
    end
end

endmodule
