`timescale 1ns / 1ps

module Circle_Display(
    input OLED_CLOCK,
    input [15:0] sw,
    output reg [15:0] oled_data,
    input [6:0] x,
    input [5:0] y,
    input [4:0] to_bar
);

    reg [15:0] backgnd_display, high_vol, med_vol, low_vol;

    // A level of 1 draws a 10-pixel radius. Each further step adds a pixel.
    wire [6:0] dx = (x >= 48) ? x - 48 : 48 - x;
    wire [5:0] dy = (y >= 32) ? y - 32 : 32 - y;
    wire [4:0] radius = 5'd9 + to_bar;
    wire [11:0] distance_sq = dx * dx + dy * dy;
    wire [9:0] radius_sq = radius * radius;

    always @(posedge OLED_CLOCK) begin
        case (sw[9:8])
            2'b01: begin // Purple, violet, pink
                backgnd_display = {5'd31, 6'd50, 5'd27};
                high_vol = {5'd31, 6'd0, 5'd15};
                med_vol = {5'd31, 6'd0, 5'd31};
                low_vol = {5'd15, 6'd0, 5'd31};
            end
            2'b10: begin // Blue
                backgnd_display = {5'd31, 6'd63, 5'd31};
                high_vol = {5'd12, 6'd63, 5'd31};
                med_vol = {5'd6, 6'd31, 5'd31};
                low_vol = {5'd0, 6'd0, 5'd25};
            end
            2'b11: begin // Orange, grey, black
                backgnd_display = {5'd31, 6'd63, 5'd31};
                high_vol = {5'd0, 6'd0, 5'd0};
                med_vol = {5'd15, 6'd31, 5'd15};
                low_vol = {5'd31, 6'd31, 5'd0};
            end
            default: begin // Red, yellow, green
                backgnd_display = {5'd0, 6'd0, 5'd0};
                high_vol = {5'd31, 6'd0, 5'd0};
                med_vol = {5'd31, 6'd63, 5'd0};
                low_vol = {5'd0, 6'd63, 5'd0};
            end
        endcase

        if (to_bar == 0 || distance_sq > radius_sq)
            oled_data <= backgnd_display;
        else if (to_bar <= 5)
            oled_data <= low_vol;
        else if (to_bar <= 10)
            oled_data <= med_vol;
        else
            oled_data <= high_vol;
    end
endmodule
