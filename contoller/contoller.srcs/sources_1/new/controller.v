`timescale 1ns / 1ps

module controller(
    input  clk,
    input  rst,
    input  arm,
    input  d_sensor,
    input  window_sensor,
    output reg alarm
);

always @(posedge clk or posedge rst)
begin
    if (rst)
        alarm <= 1'b0;
    else if (!arm)
        alarm <= 1'b0;
    else if (d_sensor || window_sensor)
        alarm <= 1'b1;
    else
        alarm <= 1'b0;
end

endmodule