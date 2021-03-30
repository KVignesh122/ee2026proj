`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.03.2021 10:02:27
// Design Name: 
// Module Name: Debounce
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


module Debounce(
    input CLOCK,
    input pb_in,
    output pb_out
);
    wire Q1;
    wire Q2;
    my_dff dut1(CLOCK,pb_in,Q1);
    my_dff dut2(CLOCK,Q1,Q2);
    
    assign pb_out = Q1 & (~Q2);

endmodule

module my_dff(
    input CLOCK,
    input P,
    output reg Q = 0
    );
    
    always @(posedge CLOCK)
    begin
        Q <= P;
    end
endmodule

