`timescale 1ns / 1ps

module tb_audio_level;
    reg clk = 0;
    reg valid = 0;
    reg [11:0] sample = 0;
    // Hold the switches steady from startup, with SW14 and SW4 on.
    reg [15:0] sw = 16'h4010;
    wire [11:0] peak;
    wire [4:0] level;
    wire [15:0] leds, circle, vertical;
    wire [7:0] tens, units;
    integer i;

    always #5 clk = ~clk;

    getMax detector(.timer(clk), .valid(valid), .sample(sample), .max(peak));
    ledDisplay meter(
        .amplitude(peak), .mic_in(sample), .sw(sw[1:0]),
        .led(leds), .ch3(tens), .ch4(units), .to_bar(level)
    );

    // Probe pixels that need more than one bit per coordinate.
    Circle_Display circle_view(
        .OLED_CLOCK(clk), .sw(sw), .x(7'd63), .y(6'd32),
        .to_bar(level), .oled_data(circle)
    );
    Vertical_Display vertical_view(
        .OLED_CLOCK(clk), .sw(sw), .x(7'd89), .y(6'd10),
        .to_bar(level), .oled_data(vertical)
    );

    task feed;
        input [11:0] value;
        input integer cycles;
        begin
            sample = value;
            repeat (cycles) @(negedge clk);
        end
    endtask

    task check_reading;
        input [11:0] expected_peak;
        input [4:0] expected_level;
        begin
            if (peak !== expected_peak || level !== expected_level)
                $fatal(1, "Expected peak %d, level %d. Got %d, %d",
                       expected_peak, expected_level, peak, level);
        end
    endtask

    initial begin
        feed(4095, 2);  // Ignore samples before the first complete ADC word.
        valid = 1;
        feed(640, 1);   // Negative excursion of 1,280 counts
        feed(1920, 3998);
        check_reading(0, 0);
        feed(1920, 1);
        check_reading(1280, 10);
        if (leds !== 1920 || {tens, units} !== 16'hFFFF)
            $fatal(1, "Raw ADC mode failed");

        feed(1920, 1);
        if (circle !== 16'hFFE0 || vertical !== 16'h0000)
            $fatal(1, "Unexpected level 10 pixels with SW0 off");
        sw[0] = 1;
        #1;
        if ({tens, units} !== 16'hF9C0 || leds !== 16'h07FF)
            $fatal(1, "Expected 10 on the display and 11 LEDs lit");
        sw[1] = 1;
        #1;
        if ({tens, units} !== 16'hFFEA)
            $fatal(1, "Expected medium at level 10");

        feed(1920, 3998);
        check_reading(1280, 10);
        feed(4095, 1);  // Maximum on the final sample must count and saturate.
        check_reading(2175, 15);
        if (units !== 8'h89 || leds !== 16'hFFFF)
            $fatal(1, "Expected high and all LEDs lit");
        feed(1920, 1);
        if (vertical !== 16'hF800 || circle !== 16'hF800)
            $fatal(1, "Expected red pixels at full scale with SW15 off");
        feed(1920, 3999);
        check_reading(0, 0);
        if (units !== 8'hC7 || leds !== 16'h0001)
            $fatal(1, "Expected low and one LED lit");

        for (i = 0; i < 16; i = i + 1) begin
            feed(1920 + 128 * i, 4000);
            check_reading(128 * i, i);
        end
        feed(1793, 4000);
        check_reading(127, 0);
        feed(0, 4000);
        check_reading(1920, 15);
        $display("PASS: peak windows, 16 levels, raw LEDs, digits and OLED pixels");
        $finish;
    end
endmodule
