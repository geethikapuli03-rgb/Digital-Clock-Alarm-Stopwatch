`timescale 1ns/1ps

module calendar_tb;

    reg clk;
    reg reset;
    reg one_day_enable;

    wire [5:0] day;
    wire [3:0] month;
    wire [15:0] year;

    calendar uut (
        .clk(clk),
        .reset(reset),
        .one_day_enable(one_day_enable),
        .day(day),
        .month(month),
        .year(year)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        one_day_enable = 0;

        #20;
        reset = 0;

        #30;
        one_day_enable = 1;
        #10;
        one_day_enable = 0;

        #30;
        one_day_enable = 1;
        #10;
        one_day_enable = 0;

        #30;
        one_day_enable = 1;
        #10;
        one_day_enable = 0;

        #50;

        $finish;

    end

endmodule