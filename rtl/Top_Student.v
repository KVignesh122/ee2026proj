`timescale 1ns / 1ps

// EE2026 audio visualizer — Vignesh Kumaravel and Kishor Kumar Haribaskar
module Top_Student(
    input J_MIC3_Pin3,
    output J_MIC3_Pin1,
    output J_MIC3_Pin4,
    input CLOCK,
    output [15:0] LED,
    input [15:0] sw,
    input btnC,
    input btnL,
    input btnR,
    input btnU,
    input btnD,
    output [7:0] JC,
    output [3:0] an,
    output [7:0] seg
);
    // Each divider toggles once per (terminal count + 1) input cycles.
    wire sample_clk, oled_clk, button_clk, scan_clk;
    Timer sample_clock(CLOCK, sample_clk, 32'd2499);     // 20 kHz
    Timer pixel_clock(CLOCK, oled_clk, 32'd7);           // 6.25 MHz
    Timer button_clock(CLOCK, button_clk, 32'd999999);   // 50 Hz
    Timer scan_clock(CLOCK, scan_clk, 32'd131233);       // ~381 Hz

    wire left, right, center;
    Debounce left_button(button_clk, btnL, left);
    Debounce right_button(button_clk, btnR, right);
    Debounce center_button(button_clk, btnC, center);

    // Pmod MIC3 on JB. The first rising edge precedes the first conversion.
    wire [11:0] mic_in;
    Audio_Capture microphone(
        .CLK(CLOCK), .cs(sample_clk), .MISO(J_MIC3_Pin3),
        .clk_samp(J_MIC3_Pin1), .sclk(J_MIC3_Pin4), .sample(mic_in)
    );

    // Audio_Capture registers the first complete sample on the second edge.
    reg [1:0] mic_ready = 0;
    always @(posedge sample_clk)
        mic_ready <= {mic_ready[0], 1'b1};

    wire [11:0] peak;
    wire [4:0] level;
    wire [7:0] tens, units;
    getMax peak_detector(
        .timer(sample_clk), .valid(mic_ready[1]), .sample(mic_in), .max(peak)
    );
    ledDisplay meter(
        .amplitude(peak), .mic_in(mic_in), .sw(sw[1:0]),
        .led(LED), .ch3(tens), .ch4(units), .to_bar(level)
    );
    segment digits(scan_clk, 8'hFF, 8'hFF, tens, units, an, seg);

    // Pmod OLED RGB on JC. Pin 3 is unused by the display.
    wire [12:0] pixel_index;
    wire [6:0] x;
    wire [5:0] y;
    wire frame_begin;
    reg [15:0] pixel_data;
    wire in_menu = sw[4] && (sw[15:12] == 0);
    reg startup = 1'b1;
    always @(negedge oled_clk)
        startup <= 1'b0;

    assign JC[2] = 1'b0;
    Oled_Display display(
        .clk(oled_clk), .reset(startup || (in_menu && center)),
        .frame_begin(frame_begin), .pixel_index(pixel_index), .pixel_data(pixel_data),
        .cs(JC[0]), .sdin(JC[1]), .sclk(JC[3]), .d_cn(JC[4]),
        .resn(JC[5]), .vccen(JC[6]), .pmoden(JC[7]),
        .sending_pixels(), .sample_pixel(), .teststate()
    );
    Coordinate_System coordinates(.pixel_index(pixel_index), .x(x), .y(y));

    // Use one meter reading for the entire frame.
    reg [4:0] frame_level = 0;
    always @(posedge oled_clk)
        if (frame_begin)
            frame_level <= level;

    wire [15:0] welcome, menu, bars, flag, vertical, circle;
    Introduction_Display welcome_view(
        .OLED_CLOCK(oled_clk), .x(x), .y(y), .oled_data(welcome)
    );
    Main_Menu menu_view(
        .OLED_CLOCK(oled_clk), .x(x), .y(y), .MENU_COLOR(menu)
    );
    Bars_Display bar_view(
        .OLED_CLOCK(oled_clk), .x(x), .y(y), .oled_data(bars),
        .sw(sw), .to_bar(frame_level), .button_CLOCK(button_clk),
        .btnL(left), .btnR(right)
    );
    Country_Flag_Display flag_view(
        .OLED_CLOCK(oled_clk), .x(x), .y(y), .oled_data(flag), .to_bar(frame_level)
    );
    Vertical_Display vertical_view(
        .OLED_CLOCK(oled_clk), .x(x), .y(y), .oled_data(vertical),
        .sw(sw), .to_bar(frame_level)
    );
    Circle_Display circle_view(
        .OLED_CLOCK(oled_clk), .x(x), .y(y), .oled_data(circle),
        .sw(sw), .to_bar(frame_level)
    );

    // The lowest numbered active view switch takes priority.
    always @* begin
        if (!sw[4])
            pixel_data = welcome;
        else if (sw[12])
            pixel_data = bars;
        else if (sw[13])
            pixel_data = flag;
        else if (sw[14])
            pixel_data = vertical;
        else if (sw[15])
            pixel_data = circle;
        else
            pixel_data = menu;
    end
endmodule
