`timescale 1ns / 1ps

module clock_alarm_top (
    input wire clk,
    input wire reset,
    input wire one_second_enable,

    input wire alarm1_enable,
    input wire [4:0] alarm1_hours,
    input wire [5:0] alarm1_minutes,
    input wire [5:0] alarm1_seconds,

    input wire alarm2_enable,
    input wire [4:0] alarm2_hours,
    input wire [5:0] alarm2_minutes,
    input wire [5:0] alarm2_seconds,

    input wire stopwatch_start_stop,

    output wire [5:0] seconds,
    output wire [5:0] minutes,
    output wire [4:0] hours,

    output wire alarm1_trigger,
    output wire alarm2_trigger,

    output wire [5:0] stopwatch_seconds,
    output wire [5:0] stopwatch_minutes,
    output wire [4:0] stopwatch_hours
);

    digital_clock clock_inst (
        .clk(clk),
        .reset(reset),
        .one_second_enable(one_second_enable),
        .seconds(seconds),
        .minutes(minutes),
        .hours(hours)
    );

    multi_alarm alarm_inst (
        .clk(clk),
        .reset(reset),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds),
        .alarm1_enable(alarm1_enable),
        .alarm1_hours(alarm1_hours),
        .alarm1_minutes(alarm1_minutes),
        .alarm1_seconds(alarm1_seconds),
        .alarm2_enable(alarm2_enable),
        .alarm2_hours(alarm2_hours),
        .alarm2_minutes(alarm2_minutes),
        .alarm2_seconds(alarm2_seconds),
        .alarm1_trigger(alarm1_trigger),
        .alarm2_trigger(alarm2_trigger)
    );

    stopwatch stopwatch_inst (
        .clk(clk),
        .reset(reset),
        .one_second_enable(one_second_enable),
        .start_stop(stopwatch_start_stop),
        .seconds(stopwatch_seconds),
        .minutes(stopwatch_minutes),
        .hours(stopwatch_hours)
    );

endmodule