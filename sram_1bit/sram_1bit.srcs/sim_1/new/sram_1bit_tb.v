`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.09.2026 17:05:22
// Design Name: 
// Module Name: sram_1bit_tb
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

module sram_1bit_tb();
reg WL;
reg BL;
reg BLB;
wire Q;
wire QB;
sram_1bit uut(
    .WL(WL),
    .BL(BL),
    .BLB(BLB),
    .Q(Q),
    .QB(QB)
);
initial begin
    $monitor("Time = %0t, WL = %b, BL = %b, BLB = %b, Q = %b, QB = %b",$time, WL, BL, BLB, Q, QB);
    // Initial
    WL = 0;
    BL = 0;
    BLB = 1;
    #10;
    // Write 1
    WL = 1;
    BL = 1;
    BLB = 0;
    #10;
    // Hold
    WL = 0;
    BL = 0;
    BLB = 1;
    #10;
    // Write 0
    WL = 1;
    BL = 0;
    BLB = 1;
    #10;
    // Hold
    WL = 0;
    BL = 1;
    BLB = 0;
    #10;
    $finish;
end
endmodule
