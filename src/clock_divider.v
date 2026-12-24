`timescale 1ns / 1ps

module clock_divider #(
    parameter integer MAX_COUNT = 100_000_000 - 1
)(
    input wire clk,
    input wire reset,
    output reg one_second_enable
);

    reg [27:0] count;

    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
            one_second_enable <= 0;
        end
        else begin
            if (count >= MAX_COUNT) begin
                count <= 0;
                one_second_enable <= 1;
            end
            else begin
                count <= count + 1'b1;
                one_second_enable <= 0;
            end
        end
    end

endmodule