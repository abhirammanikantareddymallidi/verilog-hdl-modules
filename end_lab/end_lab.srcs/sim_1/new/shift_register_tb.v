`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.11.2026 14:47:16
// Design Name: 
// Module Name: shift_register_tb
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

module shift_register_tb;
reg clk;
reg reset;
reg [1:0] sel;
reg [3:0] in;
wire [3:0] q;
shift_register uut (
    .clk(clk),
    .reset(reset),
    .sel(sel),
    .in(in),
    .q(q)
);
always #5 clk = ~clk;
initial begin
    clk = 0;
    reset = 1;
    sel = 2'b00;
    in = 4'b0000;
    #10 reset = 0;
    in = 4'b1010;
    sel = 2'b00;
    #10;
    in = 4'b1010;
    sel = 2'b01;
    #10;
    in = 4'b1100;
    sel = 2'b10;
    #10;
    sel = 2'b11;
    #10;
    in = 4'b0011;
    sel = 2'b00;
    #10;
    in = 4'b1101;
    sel = 2'b01;
    #10;
    $finish;
end
endmodule
