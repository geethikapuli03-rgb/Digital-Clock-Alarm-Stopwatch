`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.08.2026 11:35:04
// Design Name: 
// Module Name: calendar
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module calendar (
    input wire clk,
    input wire reset,
    input wire one_day_enable,

    output reg [5:0] day,
    output reg [3:0] month,
    output reg [15:0] year
);

    function is_leap_year;
        input [15:0] y;
        begin
            if ((y % 400 == 0) || ((y % 4 == 0) && (y % 100 != 0)))
                is_leap_year = 1;
            else
                is_leap_year = 0;
        end
    endfunction

    function [5:0] days_in_month;
        input [3:0] m;
        input [15:0] y;

        begin
            case (m)
                1, 3, 5, 7, 8, 10, 12:
                    days_in_month = 31;

                4, 6, 9, 11:
                    days_in_month = 30;

                2:
                    begin
                        if (is_leap_year(y))
                            days_in_month = 29;
                        else
                            days_in_month = 28;
                    end

                default:
                    days_in_month = 31;
            endcase
        end
    endfunction

    always @(posedge clk) begin

        if (reset) begin
            day   <= 6'd1;
            month <= 4'd1;
            year  <= 16'd2026;
        end

        else if (one_day_enable) begin

            if (day < days_in_month(month, year)) begin
                day <= day + 1;
            end

            else begin
                day <= 1;

                if (month < 12) begin
                    month <= month + 1;
                end

                else begin
                    month <= 1;
                    year  <= year + 1;
                end
            end
        end
    end

endmodule