`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 14:24:43
// Design Name: 
// Module Name: tb_add_sub_4bit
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


module tb_add_sub_4bit;
    reg  [3:0] a;
    reg  [3:0] b;
    reg        sel;
    wire [3:0] re;
    wire c;
    arithmetic_circuit uut (
        .a(a),
        .b(b),
        .sel(sel),
        .re(re),
        .c(c)
    );
    initial begin
        $monitor("Time=%0t | sel=%b | A=%d | B=%d | result=%d", $time, sel, a, b, re);
        a = 4'd7; b = 4'd3; sel = 1'b0; #10;
        a = 4'd7; b = 4'd3; sel = 1'b1; #10;
        a = 4'd5; b = 4'd4; sel = 1'b0; #10;
        a = 4'd5; b = 4'd4; sel = 1'b1; #10;
        $finish;
    end
endmodule

