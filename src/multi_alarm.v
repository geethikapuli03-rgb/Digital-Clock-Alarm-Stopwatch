`timescale 1ns / 1ps

module multi_alarm(
    input wire clk,
    input wire reset,

    input wire [4:0] hours,
    input wire [5:0] minutes,
    input wire [5:0] seconds,

    input wire alarm1_enable,
    input wire [4:0] alarm1_hours,
    input wire [5:0] alarm1_minutes,
    input wire [5:0] alarm1_seconds,

    input wire alarm2_enable,
    input wire [4:0] alarm2_hours,
    input wire [5:0] alarm2_minutes,
    input wire [5:0] alarm2_seconds,

    output reg alarm1_trigger,
    output reg alarm2_trigger
);

    always @(posedge clk) begin
        if (reset) begin
            alarm1_trigger <= 0;
            alarm2_trigger <= 0;
        end
        else begin
            alarm1_trigger <= alarm1_enable &&
                (hours == alarm1_hours) &&
                (minutes == alarm1_minutes) &&
                (seconds == alarm1_seconds);

            alarm2_trigger <= alarm2_enable &&
                (hours == alarm2_hours) &&
                (minutes == alarm2_minutes) &&
                (seconds == alarm2_seconds);
        end
    end

endmodule