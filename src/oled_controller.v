`timescale 1ns / 1ps

module oled_controller_tb;

    reg clk;
    reg reset;

    reg [4:0] hours;
    reg [5:0] minutes;
    reg [5:0] seconds;

    reg [5:0] calendar_day;
    reg [3:0] calendar_month;
    reg [15:0] calendar_year;

    reg alarm_out;

    wire [7:0] oled_data;
    wire oled_valid;

    oled_controller uut (
        .clk(clk),
        .reset(reset),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds),
        .calendar_day(calendar_day),
        .calendar_month(calendar_month),
        .calendar_year(calendar_year),
        .alarm_out(alarm_out),
        .oled_data(oled_data),
        .oled_valid(oled_valid)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        hours = 0;
        minutes = 0;
        seconds = 0;

        calendar_day = 1;
        calendar_month = 1;
        calendar_year = 2026;

        alarm_out = 0;

        #20;
        reset = 0;

        #50;
        seconds = 5;
        alarm_out = 1;

        #50;
        alarm_out = 0;

        #50;
        $finish;
    end

endmodule