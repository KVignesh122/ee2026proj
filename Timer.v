`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.03.2021 10:16:17
// Design Name: 
// Module Name: Timer_6.25Mhz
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


module clk6p25m(
   input CLOCK,
   output reg clk
);
    
     reg [2:0]Count = 3'b000; // n = 28 based on the formula
     initial begin 
        clk = 0;
     end
     
     always @(posedge CLOCK)
     begin
         Count <= (Count == 3'b111) ? 0 : (Count + 1);
         clk = (Count == 3'b111) ? ~clk : clk;
     end
endmodule

// Slow clock for debouncing 
module clock_div(
    input CLOCK,
    output reg slow_clk
);
    reg [31:0]Count = 32'b0;
    initial begin
    slow_clk = 0;
    end
    always @(posedge CLOCK)
    begin
        Count <= (Count == 32'b111111100101000000101010 ) ? 0 : (Count + 1);
        slow_clk <= (Count < 32'b111111100101000000101010 ) ? ~slow_clk : slow_clk;
    end
endmodule
