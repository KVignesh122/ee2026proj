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
    input [11:0] sample,
    input onOff,
    output [11:0] led
    );
    
//    initial begin
//        led = 12'b0;
//    end
    
//    always @ (sample) begin
//        led <= (onOff == 1) ? sample : 12'b0;
//    end
  
    assign led = (onOff == 1) ? sample : 12'b0;
    
endmodule
