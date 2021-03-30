`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.03.2021 09:38:15
// Design Name: 
// Module Name: ledDisplay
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


module ledDisplay(
    input [11:0] amplitude,
    input [11:0] mic_in,
    input timer1,
    input timer2,
    input [1:0] onOff,
    output reg [15:0] led,
    output reg [7:0] ch1,
    output reg [7:0] ch2,
    output reg [7:0] ch3,
    output reg [7:0] ch4,
    output reg [4:0] to_bar
    );
    
    wire timer;
    reg [11:0] to_display;
    assign timer = (onOff == 1) ? timer2 : timer1;
    
    always @ (posedge timer) begin
        ch1 <= 8'b1111_1111; // All blank
        ch2 <= 8'b1111_1111;
        to_display = amplitude - 1920; // Baseline noise amplitude is around 1920
        if (onOff[0] == 0) begin
            led <= {4'b0, mic_in};
            ch3 <= 8'b1111_1111; // All blank
            ch4 <= 8'b1111_1111;
        end
        else if(to_display < 256)begin// Level 0
            led <= {15'b0, 1'b1};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1100_0111; // L
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1100_0000; // 0
            end
            to_bar <= 0;
        end
        else if (to_display < 2100) begin // Level 1
            led <= {14'b0, 2'b11};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1100_0111; // L
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1111_1001; // 1
            end
            to_bar <= 1;
        end
        else if (to_display < 2260) begin// Level 2
            led <= {13'b0, 3'b111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1100_0111; // L
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1010_0100; // 2
            end
            to_bar <= 2;
        end
        else if (to_display < 2390) begin // Level 3
            led <= {12'b0, 4'b1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1100_0111; // L
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1011_0000; // 3
            end
            to_bar <= 3;
        end
        else if (to_display < 2520) begin // Level 4
            led <= {11'b0, 5'b1_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1100_0111; // L
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1001_1001; // 4
            end
            to_bar <= 4;
        end
        else if (to_display < 2650) begin // Level 5
            led <= {10'b0, 6'b11_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1100_0111; // L
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1001_0010; // 5
            end
            to_bar <= 5;
        end
        else if (to_display < 2780) begin // Level 6
            led <= {9'b0, 7'b111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1110_1010; // M
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1000_0010; // 6
            end
            to_bar <= 6;
        end
        else if (to_display < 2910) begin // Level 7
            led <= {8'b0, 8'b1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1110_1010; // M
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1111_1000; // 7
            end
            to_bar <= 7;
        end
        else if (to_display < 3040) begin // Level 8
            led <= {7'b0, 9'b1_1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1110_1010; // M
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1000_0000; // 8
            end
            to_bar <= 8;
        end
        else if (to_display < 3170) begin // Level 9
            led <= {6'b0, 10'b11_1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1110_1010; // M
            end
            else begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1001_0000; // 9
            end
            to_bar <= 9;
        end
        else if (to_display < 3300) begin // Level 10
            led <= {5'b0, 11'b111_1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1110_1010; // M
            end
            else begin
                ch3 <= 8'b1111_1001; // 1
                ch4 <= 8'b1111_1111; // 0
            end
            to_bar <= 10;
        end
        else if (to_display < 3430) begin // Level 11
            led <= {4'b0, 12'b1111_1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1000_1001; // H
            end
            else begin
                ch3 <= 8'b1111_1001; // 1
                ch4 <= 8'b1111_1001; // 1
            end
            to_bar <= 11;
        end
        else if (to_display < 3560) begin// Level 12
            led <= {3'b0, 13'b1_1111_1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1000_1001; // H
            end
            else begin
                ch3 <= 8'b1111_1001; // 1
                ch4 <= 8'b1010_0100; // 2
            end
            to_bar <= 12;
        end
        else if (to_display < 3690) begin// Level 13
            led <= {2'b0, 14'b11_1111_1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1000_1001; // H
            end
            else begin
                ch3 <= 8'b1111_1001; // 1
                ch4 <= 8'b1011_0000; // 3
            end
            to_bar <= 13; 
        end
        else if (to_display < 3820) begin // Level 14
            led <= {1'b0, 15'b111_1111_1111_1111};
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1000_1001; // H
            end
            else begin
                ch3 <= 8'b1111_1001; // 1
                ch4 <= 8'b1001_1001; // 4
            end
            to_bar <= 14;
        end
        else if (to_display < 3950) begin // Level 15
            led <= 16'b1111_1111_1111_1111;
            if (onOff[1] == 1) begin
                ch3 <= 8'b1111_1111;
                ch4 <= 8'b1000_1001; // H
            end
            else begin
                ch3 <= 8'b1111_1001; // 1
                ch4 <= 8'b1001_0010; // 5
            end
            to_bar <= 15;
        end
    end
    
endmodule
