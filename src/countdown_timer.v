`timescale 1ns / 1ps
module countdown_timer (
    input wire clk,
    input wire reset,
    input wire one_second_enable,

    input wire load,
    input wire start,

    input wire [4:0] set_hours,
    input wire [5:0] set_minutes,
    input wire [5:0] set_seconds,

    output reg [4:0] hours,
    output reg [5:0] minutes,
    output reg [5:0] seconds,

    output reg done
);

always @(posedge clk) begin

    if (reset) begin
        hours   <= 5'd0;
        minutes <= 6'd0;
        seconds <= 6'd0;
        done    <= 1'b0;
    end

    else if (load) begin
        hours   <= set_hours;
        minutes <= set_minutes;
        seconds <= set_seconds;
        done    <= 1'b0;
    end

    else if (start && one_second_enable) begin

        if (hours == 0 && minutes == 0 && seconds == 0) begin
            done <= 1'b1;
        end

        else if (seconds > 0) begin
            seconds <= seconds - 1'b1;
        end

        else if (minutes > 0) begin
            minutes <= minutes - 1'b1;
            seconds <= 6'd59;
        end

        else if (hours > 0) begin
            hours <= hours - 1'b1;
            minutes <= 6'd59;
            seconds <= 6'd59;
        end

    end

end

endmodule