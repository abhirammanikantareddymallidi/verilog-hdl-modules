`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2026 16:02:17
// Design Name: 
// Module Name: moore_1010_detector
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


module moore_1010_detector (
    input wire clk,
    input wire reset,
    input wire x,
    output reg z
);

    parameter S0 = 3'b000, 
              S1 = 3'b001, 
              S2 = 3'b010, 
              S3 = 3'b011, 
              S4 = 3'b100;

    reg [2:0] current_state, next_state;

    always @(posedge clk or posedge reset) begin
        if (reset) 
            current_state <= S0;
        else       
            current_state <= next_state;
    end

    always @(*) begin
        next_state = current_state;
        case (current_state)
            S0: if (x == 1'b1) next_state = S1; else next_state = S0;
            S1: if (x == 1'b0) next_state = S2; else next_state = S1;
            S2: if (x == 1'b1) next_state = S3; else next_state = S0;
            S3: if (x == 1'b0) next_state = S4; else next_state = S1;
            S4: if (x == 1'b1) next_state = S1; else next_state = S0;
            default: next_state = S0;
        endcase
    end

    always @(*) begin
        if (current_state == S4) 
            z = 1'b1;
        else                     
            z = 1'b0;
    end

endmodule

