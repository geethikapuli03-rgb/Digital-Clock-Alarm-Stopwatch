`timescale 1ns / 1ps

module clock_alarm_top_tb;

    reg clk, reset, one_second_enable;
    reg alarm1_enable, alarm2_enable;
    reg [4:0] alarm1_hours, alarm2_hours;
    reg [5:0] alarm1_minutes, alarm2_minutes;
    reg [5:0] alarm1_seconds, alarm2_seconds;
    reg stopwatch_start_stop;

    wire [5:0] seconds, minutes;
    wire [4:0] hours;
    wire alarm1_trigger, alarm2_trigger;
    wire [5:0] stopwatch_seconds, stopwatch_minutes;
    wire [4:0] stopwatch_hours;

    clock_alarm_top uut (
        .clk(clk),
        .reset(reset),
        .one_second_enable(one_second_enable),
        .alarm1_enable(alarm1_enable),
        .alarm1_hours(alarm1_hours),
        .alarm1_minutes(alarm1_minutes),
        .alarm1_seconds(alarm1_seconds),
        .alarm2_enable(alarm2_enable),
        .alarm2_hours(alarm2_hours),
        .alarm2_minutes(alarm2_minutes),
        .alarm2_seconds(alarm2_seconds),
        .stopwatch_start_stop(stopwatch_start_stop),
        .seconds(seconds),
        .minutes(minutes),
        .hours(hours),
        .alarm1_trigger(alarm1_trigger),
        .alarm2_trigger(alarm2_trigger),
        .stopwatch_seconds(stopwatch_seconds),
        .stopwatch_minutes(stopwatch_minutes),
        .stopwatch_hours(stopwatch_hours)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        one_second_enable = 0;

        alarm1_enable = 1;
        alarm2_enable = 1;

        alarm1_hours = 0;
        alarm1_minutes = 0;
        alarm1_seconds = 3;

        alarm2_hours = 0;
        alarm2_minutes = 0;
        alarm2_seconds = 5;

        stopwatch_start_stop = 0;

        #20;
        reset = 0;

        repeat (8) begin
            @(negedge clk);
            one_second_enable = 1;
            @(negedge clk);
            one_second_enable = 0;
        end

        $finish;
    end

endmodule