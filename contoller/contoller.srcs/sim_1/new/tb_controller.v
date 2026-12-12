`timescale 1ns / 1ps

module controller_tb;

    reg clk;
    reg rst;
    reg arm;
    reg d_sensor;
    reg window_sensor;
    wire alarm;

    controller uut (
        .clk(clk),
        .rst(rst),
        .arm(arm),
        .d_sensor(d_sensor),
        .window_sensor(window_sensor),
        .alarm(alarm)
    );

    always #5 clk = ~clk;
    initial begin
        clk = 0;
        rst = 1;
        arm = 0;
        d_sensor = 0;
        window_sensor = 0;
        #10 rst = 0;
        #10;
        arm = 1;
        #10;
        d_sensor = 1;
        #10;
        d_sensor = 0;
        #10;
        window_sensor = 1;
        #10;
        window_sensor = 0;
        #10;
        d_sensor = 1;
        window_sensor = 1;
        #10;
        arm = 0;
        d_sensor = 0;
        window_sensor = 0;
        #10;
        rst = 1;
        #10;
        rst = 0;
        #20;
        $finish;
    end

endmodule