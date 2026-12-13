`timescale 1ns / 1ps

// Four 48x32 tiles show the view icons and their switch numbers.
module Main_Menu(
    input OLED_CLOCK,
    input [6:0] x,
    input [5:0] y,
    output reg [15:0] MENU_COLOR
);
    wire [1:0] tile = {y[5], x >= 48};
    wire [5:0] col = (x >= 48) ? x - 7'd48 : x;
    wire [4:0] row = y[4:0];

    // Each row of the label is "SW1" followed by the tile's final digit.
    // Glyphs are stored top to bottom and drawn at twice their native size.
    localparam [74:0] PREFIX = {
        15'b111_0_10001_00_010_0,
        15'b100_0_10001_00_110_0,
        15'b111_0_10101_00_010_0,
        15'b001_0_10101_00_010_0,
        15'b111_0_01010_00_111_0
    };
    reg [14:0] digit;
    always @* begin
        case (tile)
            0: digit = 15'b111_001_111_100_111;  // 2
            1: digit = 15'b111_001_111_001_111;  // 3
            2: digit = 15'b101_101_111_001_001;  // 4
            3: digit = 15'b111_100_111_001_111;  // 5
            default: digit = 0;
        endcase
    end

    wire [2:0] glyph_row = (row - 19) / 2;
    wire [4:0] glyph_col = (col - 6) / 2;
    wire [17:0] label_row = {PREFIX[74 - 15 * glyph_row -: 15],
                             digit[14 - 3 * glyph_row -: 3]};
    wire [5:0] dx = (col >= 24) ? col - 24 : 24 - col;
    wire [4:0] dy = (row >= 9) ? row - 9 : 9 - row;
    wire [10:0] distance_sq = dx * dx + dy * dy;

    always @(posedge OLED_CLOCK) begin
        MENU_COLOR <= 16'h0000;
        if (row == 0 || col == 0 || x == 95 || y == 63)
            MENU_COLOR <= 16'h4208;
        else if (row >= 19 && row <= 28 && col >= 6 && col <= 41) begin
            if (label_row[17 - glyph_col])
                MENU_COLOR <= 16'hFFFF;
        end else if (row >= 3 && row <= 15 && col >= 14 && col <= 33) begin
            case (tile)
                0: begin // Stacked volume bar
                    if (dx <= 5 && row[1:0] != 2)
                        MENU_COLOR <= row < 6 ? 16'hF800 : row < 10 ? 16'hFFE0 : 16'h07E0;
                end
                1: begin // Tricolour flag
                    MENU_COLOR <= col < 21 ? 16'h001F : col < 27 ? 16'hFFFF : 16'hF800;
                end
                2: begin // Rising bars
                    if (col >= 28)
                        MENU_COLOR <= 16'hF800;
                    else if (col >= 21 && col <= 25 && row >= 7)
                        MENU_COLOR <= 16'hFFE0;
                    else if (col <= 18 && row >= 11)
                        MENU_COLOR <= 16'h07E0;
                end
                3: begin // Circle
                    if (distance_sq <= 36)
                        MENU_COLOR <= 16'h07FF;
                end
            endcase
        end
    end
endmodule
