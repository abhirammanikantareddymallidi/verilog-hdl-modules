`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 14:07:09
// Design Name: 
// Module Name: arthmetic_circuit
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


module arthmetic_circuit(s,a,b,re,c);
input s;
input [3:0]a;
input [3:0]b;
output reg [3:0]re;
output reg [3:0]c;
always@(*)begin
case ({s})
0: 
begin
re = a^b;
      c = a&b;
 end
1: 
begin
re = a^b;
      c = (~a)&b;
      end 
endcase
end
endmodule
