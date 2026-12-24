`timescale 1ns / 1ps

module stopwatch_tb;

    reg clk;
    reg reset;
    reg one_second_enable;
    reg start_stop;

    wire [5:0] seconds;
    wire [5:0] minutes;
    wire [4:0] hours;

    stopwatch uut (
        .clk(clk),
        .reset(reset),
        .one_second_enable(one_second_enable),
        .start_stop(start_stop),
        .seconds(seconds),
        .minutes(minutes),
        .hours(hours)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        one_second_enable = 0;
        start_stop = 0;

        #20;
        reset = 0;

        @(negedge clk);
        start_stop = 1;
        @(negedge clk);
        start_stop = 0;

        repeat (65) begin
            @(negedge clk);
            one_second_enable = 1;
            @(negedge clk);
            one_second_enable = 0;
        end

        @(negedge clk);
        start_stop = 1;
        @(negedge clk);
        start_stop = 0;

        #20;
        $finish;
    end

endmodule