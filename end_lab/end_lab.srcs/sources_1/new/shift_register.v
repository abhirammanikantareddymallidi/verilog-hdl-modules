`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.11.2026 14:23:08
// Design Name: 
// Module Name: shift_register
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


module shift_register(
    input clk,
    input reset,
    input [1:0] sel,
    input [3:0] in,
    output reg [3:0] q
);
always @(posedge clk or posedge reset)
begin
    if (reset)
        q <= 4'b0000;
    else
    begin
        case (sel)
            2'b00: q <= in << 1; 
            2'b01: q <= in >> 1;
            2'b10: q <= in;
        endcase
    end
end
endmodule

