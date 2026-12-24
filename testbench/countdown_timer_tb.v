`timescale 1ns / 1ps

module countdown_timer_tb;

reg clk;
reg reset;
reg one_second_enable;
reg load;
reg start;

reg [4:0] set_hours;
reg [5:0] set_minutes;
reg [5:0] set_seconds;

wire [4:0] hours;
wire [5:0] minutes;
wire [5:0] seconds;
wire done;

countdown_timer uut (
    .clk(clk),
    .reset(reset),
    .one_second_enable(one_second_enable),
    .load(load),
    .start(start),
    .set_hours(set_hours),
    .set_minutes(set_minutes),
    .set_seconds(set_seconds),
    .hours(hours),
    .minutes(minutes),
    .seconds(seconds),
    .done(done)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    one_second_enable = 0;
    load = 0;
    start = 0;

    set_hours = 0;
    set_minutes = 0;
    set_seconds = 5;

    #20;

    reset = 0;

    load = 1;
    #10;
    load = 0;

    start = 1;

    repeat(5) begin
        #10;
        one_second_enable = 1;
        #10;
        one_second_enable = 0;
    end

    #20;

    $finish;

end

endmodule