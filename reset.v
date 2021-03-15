`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.03.2021 10:38:18
// Design Name: 
// Module Name: reset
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

module debounce(
    input pb_1,
    input clk,
    output pb_out
);
    wire slow_clk;
    wire Q1,Q2,Q2_bar,Q0;
    clock_div u1(clk,slow_clk);
    my_dff d1(slow_clk, pb_1,Q1 );
    my_dff d2(slow_clk, Q1,Q2 );
    
    assign Q2_bar = ~Q2;
    assign pb_out = Q1 & Q2_bar;
    
endmodule

// D- Flip Flop for Debouncing
module my_dff(
    input DFF_CLOCK, D, 
    output reg Q = 0
);
    always @ (posedge DFF_CLOCK)
    begin
    Q <= D;
    end

endmodule
