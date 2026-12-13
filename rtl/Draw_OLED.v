`timescale 1ns / 1ps

module Bars_Display(
    input [15:0] sw,
    input btnL,
    input btnR,
    input OLED_CLOCK,
    input button_CLOCK,
    output reg [15:0] oled_data,
    input [6:0] x,
    input [5:0] y,
    input [4:0] to_bar
);

    reg [15:0] border_display, backgnd_display, high_vol, med_vol, low_vol;
    reg [6:0] bar_left = 7'd37;

    always @(posedge button_CLOCK) begin
        if (sw[4] && sw[12]) begin
            if (btnR && bar_left < 67)
                bar_left <= bar_left + 7'd10;
            else if (btnL && bar_left > 7)
                bar_left <= bar_left - 7'd10;
        end
    end

    wire thin_border = (x == 0 || x == 95 || y == 0 || y == 63);
    wire thick_border = (x <= 2 || x >= 93 || y <= 2 || y >= 61);
    wire border = sw[2] && (sw[3] ? thick_border : thin_border);

    // Count three-pixel stripes from the bottom, with a gap every fourth row.
    wire [4:0] stripe = (7'd64 - y) >> 2;
    wire in_stripe = (y >= 61) || (y >= 2 && y[1:0] != 1);

    always @(posedge OLED_CLOCK) begin
        case ({sw[5], sw[6]})
            2'b01: begin // Ocean Blue
                border_display = {5'd6, 6'd12, 5'd31};
                backgnd_display = {5'd31, 6'd63, 5'd31};
                high_vol = {5'd12, 6'd63, 5'd31};
                med_vol = {5'd6, 6'd31, 5'd31};
                low_vol = {5'd0, 6'd0, 5'd25};
            end

            2'b10: begin // Rose, Violet, Blue-Purple
                border_display = {5'd31, 6'd0, 5'd31};
                backgnd_display = {5'd31, 6'd50, 5'd27};
                high_vol = {5'd31, 6'd0, 5'd15};
                med_vol = {5'd31, 6'd0, 5'd31};
                low_vol = {5'd15, 6'd0, 5'd31};
            end

            2'b11: begin // Purple, Brown, Grey
                border_display = {5'd15, 6'd15, 5'd31};
                backgnd_display = {5'd2, 6'd8, 5'd2};
                high_vol = {5'd15, 6'd15, 5'd7};
                med_vol = {5'd15, 6'd31, 5'd15};
                low_vol = {5'd15, 6'd15, 5'd15};
            end

            default: begin // Red, yellow, green
                border_display = {5'd31, 6'd63, 5'd31};
                backgnd_display = {5'd0, 6'd0, 5'd0};
                high_vol = {5'd31, 6'd0, 5'd0};
                med_vol = {5'd31, 6'd63, 5'd0};
                low_vol = {5'd0, 6'd63, 5'd0};
            end
        endcase

        if (x >= bar_left && x <= bar_left + 20 && in_stripe && stripe <= to_bar) begin
            if (stripe <= 5)
                oled_data <= low_vol;
            else if (stripe <= 10)
                oled_data <= med_vol;
            else
                oled_data <= high_vol;
        end else begin
            oled_data <= border ? border_display : backgnd_display;
        end
    end
endmodule
