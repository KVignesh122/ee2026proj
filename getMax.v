`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.03.2021 11:16:01
// Design Name: 
// Module Name: getMax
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


module getMax(
    input timer, 
    input [11:0] sample,
    output reg [11:0] max
    );
    
    reg [11:0] reset;
    
    initial begin
        max = sample;
        reset = 12'b0;
    end
    
    always @ (posedge timer) begin
        if (sample > max) begin
            max <= sample;
        end
            
        reset <= (reset == 12'b1111_1001_1111) ? 12'b0 : reset + 1;
        max <= (reset == 12'b1111_1001_1111) ? sample : max;
    end
    
endmodule
