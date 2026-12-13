`timescale 1ns / 1ps

// Publish the largest excursion from the microphone bias every 200 ms.
module getMax(
    input timer,
    input valid,
    input [11:0] sample,
    output reg [11:0] max = 0
);
    localparam [11:0] BIAS = 12'd1920;
    localparam [11:0] LAST_SAMPLE = 12'd3999;  // 4,000 samples at 20 kHz

    reg [11:0] count = 0;
    reg [11:0] peak = 0;
    wire [11:0] magnitude = (sample >= BIAS) ? sample - BIAS : BIAS - sample;
    wire [11:0] next_peak = (magnitude > peak) ? magnitude : peak;

    always @(posedge timer) begin
        if (valid) begin
            if (count == LAST_SAMPLE) begin
                max <= next_peak;
                peak <= 0;
                count <= 0;
            end else begin
                peak <= next_peak;
                count <= count + 1'b1;
            end
        end
    end
endmodule
