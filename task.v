`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.03.2021 08:33:58
// Design Name: 
// Module Name: task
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


module generate_pulse(
        input clock,
        input button,
        output reg pulse
    );
    
    wire Qdff1;
    wire OutDff2;
    wire new_clk;
    
    slow_clock dut(clock, new_clk);
    
    dff1 first(new_clk, button, Qdff1);
    dff2 second(new_clk, Qdff1, OutDff2);
    
    always @ (posedge new_clk) begin
        pulse = (Qdff1 & OutDff2) ? 1:0;
    end
    
endmodule
