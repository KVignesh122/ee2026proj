`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.03.2021 22:21:42
// Design Name: 
// Module Name: segment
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


module segment(
    input timer,
    input [7:0] ch1,
    input [7:0] ch2,
    input [7:0] ch3,
    input [7:0] ch4,
    output reg [3:0] an,
    output reg [7:0] seg
    );
    
    initial begin
        an = 4'b1111;
        seg = 8'b1111_1111;
    end
    
    always @ (posedge timer) begin
        case (an)
            4'b1111 : begin
                an <= 4'b1101;
                seg <= ch3;
            end
            4'b1101 : begin
                an <= 4'b1110;
                seg <= ch4;
            end
            4'b1110 : begin
                an <= 4'b0111;
                seg <= ch1;
            end
            4'b0111 : begin
                an <= 4'b1011;
                seg <= ch2;
            end
            4'b1011 : begin
                an <= 4'b1101;
                seg <= ch3;
            end
        endcase
    end
    
endmodule
