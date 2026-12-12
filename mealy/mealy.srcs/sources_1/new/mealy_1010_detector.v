`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2026 15:59:53
// Design Name: 
// Module Name: mealy_1010_detector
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


module mealy_1010_detector (
    input wire clk,
    input wire reset,
    input wire x,
    output reg z
);

    parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;
    reg [1:0] current_state, next_state;

    always @(posedge clk or posedge reset) begin
        if (reset) 
            current_state <= S0;
        else 
            current_state <= next_state;
    end

    always @(*) begin
        next_state = current_state;
        z = 1'b0;

        case (current_state)
            S0: begin
                if (x == 1'b1) next_state = S1;
                else           next_state = S0;
            end
            S1: begin
                if (x == 1'b0) next_state = S2;
                else           next_state = S1;
            end
            S2: begin
                if (x == 1'b1) next_state = S3;
                else           next_state = S0;
            end
            S3: begin
                if (x == 1'b0) begin
                    next_state = S0;
                    z = 1'b1;
                end else begin
                    next_state = S1;
                end
            end
            default: next_state = S0;
        endcase
    end

endmodule

