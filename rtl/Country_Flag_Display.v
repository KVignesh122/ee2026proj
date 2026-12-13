`timescale 1ns / 1ps

module Country_Flag_Display(
    input OLED_CLOCK,
    input [6:0] x,
    input [5:0] y,
    input [4:0] to_bar,
    output reg [15:0] oled_data
);
    localparam [15:0] WHITE = 16'hFFFF;
    localparam [15:0] RED   = 16'hF800;
    localparam [15:0] BLUE  = 16'h00FF;

    always @(posedge OLED_CLOCK) begin
        if (to_bar <= 5) begin
            // France
            if (x <= 32)
                oled_data <= BLUE;
            else if (x <= 61)
                oled_data <= WHITE;
            else
                oled_data <= RED;
        end else if (to_bar <= 10) begin
            // Norway
            if ((x >= 21 && x <= 24) || (y >= 29 && y <= 34))
                oled_data <= BLUE;
            else if ((x >= 18 && x <= 27) || (y >= 25 && y <= 39))
                oled_data <= WHITE;
            else
                oled_data <= RED;
        end else begin
            // Russia
            if (y <= 20)
                oled_data <= WHITE;
            else if (y <= 40)
                oled_data <= BLUE;
            else
                oled_data <= RED;
        end
    end
endmodule
