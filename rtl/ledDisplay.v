`timescale 1ns / 1ps

module ledDisplay(
    input [11:0] amplitude,
    input [11:0] mic_in,
    input [1:0] sw,
    output [15:0] led,
    output reg [7:0] ch3,
    output reg [7:0] ch4,
    output [4:0] to_bar
);
    // One level per 128 ADC counts. Keep the OLED active in raw LED mode.
    wire [4:0] level = amplitude[11:7];
    assign to_bar = (level > 15) ? 5'd15 : level;
    // Level zero lights the first LED, level 15 lights the whole row.
    assign led = sw[0] ? (16'hFFFF >> (5'd15 - to_bar)) : {4'b0, mic_in};

    // Active-low segments, ordered dp, g, f, e, d, c, b, a.
    localparam [7:0] BLANK = 8'hFF;
    function [7:0] digit;
        input [4:0] value;
        begin
            case (value)
                0: digit = 8'hC0;
                1: digit = 8'hF9;
                2: digit = 8'hA4;
                3: digit = 8'hB0;
                4: digit = 8'h99;
                5: digit = 8'h92;
                6: digit = 8'h82;
                7: digit = 8'hF8;
                8: digit = 8'h80;
                9: digit = 8'h90;
                default: digit = BLANK;
            endcase
        end
    endfunction

    always @* begin
        ch3 = BLANK;
        ch4 = BLANK;
        if (sw[0]) begin
            if (sw[1]) begin
                if (to_bar <= 5)
                    ch4 = 8'hC7;  // L
                else if (to_bar <= 10)
                    ch4 = 8'hEA;  // M
                else
                    ch4 = 8'h89;  // H
            end else if (to_bar >= 10) begin
                ch3 = digit(1);
                ch4 = digit(to_bar - 5'd10);
            end else begin
                ch4 = digit(to_bar);
            end
        end
    end
endmodule
