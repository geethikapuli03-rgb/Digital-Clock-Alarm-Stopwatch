`timescale 1ns / 1ps

module digital_clock_tb;

    reg clk;
    reg reset;
    reg one_second_enable;

    wire [5:0] seconds;
    wire [5:0] minutes;
    wire [4:0] hours;

    digital_clock uut (
        .clk(clk),
        .reset(reset),
        .one_second_enable(one_second_enable),
        .seconds(seconds),
        .minutes(minutes),
        .hours(hours)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        one_second_enable = 0;

        #20;
        reset = 0;

        repeat (65) begin
            @(negedge clk);
            one_second_enable = 1;
            @(negedge clk);
            one_second_enable = 0;
        end

        #20;
        $finish;
    end

endmodule