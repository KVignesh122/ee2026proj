`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.03.2021 09:01:15
// Design Name: 
// Module Name: Coordinate_System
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


module Coordinate_System(
    input [12:0] pixel_index,
    output [6:0] x,
    output [5:0] y
    );
     
     assign x = pixel_index%96; // Columns
     assign y = pixel_index/96; // Rows
     
endmodule
