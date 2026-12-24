`timescale 1ns / 1ps

module clock_divider_tb;

    reg clk;
    reg reset;
    wire one_second_enable;

    clock_divider #(
        .MAX_COUNT(4)
    ) uut (
        .clk(clk),
        .reset(reset),
        .one_second_enable(one_second_enable)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        #20;
        reset = 0;

        #100;
        $finish;
    end

endmodule