`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 14:20:57
// Design Name: 
// Module Name: add_sub_4bit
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


module add_sub_4bit (
    input  [3:0]a,       
    input  [3:0]b,       
    input  sel,     
    output reg [3:0] re,  
    output reg c     
);
    always @(*) begin
        case (sel)
            1'b0: {c, re} = a + b; 
            1'b1: {c, re} = a - b; 
            default: {c, re} = 5'b00000;
        endcase
    end
endmodule
