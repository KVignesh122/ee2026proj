`timescale 1ns / 1ps

module Coordinate_System(
    input [12:0] pixel_index,
    output [6:0] x,
    output [5:0] y
    );

     assign x = pixel_index%96; // Columns
     assign y = pixel_index/96; // Rows

endmodule
