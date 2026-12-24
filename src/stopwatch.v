`timescale 1ns / 1ps

module stopwatch(
    input wire clk,
    input wire reset,
    input wire one_second_enable,
    input wire start_stop,

    output reg [5:0] seconds,
    output reg [5:0] minutes,
    output reg [4:0] hours
);

    reg running;

    always @(posedge clk) begin
        if (reset) begin
            seconds <= 0;
            minutes <= 0;
            hours <= 0;
            running <= 0;
        end
        else begin
            if (start_stop)
                running <= ~running;

            if (one_second_enable && running) begin
                if (seconds == 59) begin
                    seconds <= 0;

                    if (minutes == 59) begin
                        minutes <= 0;

                        if (hours == 23)
                            hours <= 0;
                        else
                            hours <= hours + 1'b1;
                    end
                    else
                        minutes <= minutes + 1'b1;
                end
                else
                    seconds <= seconds + 1'b1;
            end
        end
    end

endmodule