`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.03.2021 09:27:14
// Design Name: 
// Module Name: clk20k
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


module clk20k(
    input clk,
    output reg new_clk
    );
    
    reg [31:0] COUNT = 32'b0;
    
    initial begin
        new_clk = 0;
    end
    
    always @ (posedge clk) begin
        COUNT <= (COUNT == 12'b100111000011) ? 0 : COUNT + 1;
        new_clk <= (COUNT == 12'b100111000011) ? ~new_clk : new_clk;
    end
endmodule
