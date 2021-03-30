`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.03.2021 09:16:12
// Design Name: 
// Module Name: Country_Flag_Display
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


module Country_Flag_Display(
                input [15:0]sw,
                input OLED_CLOCK, // 6.25 Mhz to display the border and volume levels
                output reg [15:0]oled_data,
                input [6:0]x,
                input [5:0]y,
                input [4:0]to_bar
    );
    
    reg [15:0] backgnd_display = 16'h0;
    parameter [15:0] WHITE  = 16'hFFFF;
    parameter [15:0] GREEN  = 16'h07E0;
    parameter [15:0] YELLOW = 16'hFFE0;
    parameter [15:0] RED    = 16'hF800;
    parameter [15:0] BLACK  = 16'h0000;
    parameter [15:0] BLUE   = 16'h00FF;
    parameter [15:0] PURPLE = 16'hD198;
    parameter [15:0] ORANGE = 16'hFBE0;
    parameter [15:0] CYAN   = 16'h07FD;
    parameter [15:0] PINK   = 16'hFC9C;
    
    always @(posedge OLED_CLOCK)
    begin
        oled_data <= backgnd_display;
        
        // Russia
       if(y >= 0 && y <= 20 && to_bar <= 15)
            oled_data <= WHITE;
       if(y >= 21 && y <= 40 && to_bar <= 15)
            oled_data <= BLUE;
       if(y >= 41 && y <= 63 && to_bar <= 15)
            oled_data <= RED;
       
       // Norway
       if(((y >= 0 && y <= 24) && ((x >= 0 && x <= 17) || (x >= 28 && x <= 95))) &&  to_bar <= 10)
            oled_data <= RED;
       if(((y >= 0 && y <= 24) && ((x >= 18 && x <= 20) || (x >= 25 && x <= 27))) && to_bar <= 10)
            oled_data <= WHITE;  
       if(((y >= 0 && y <= 24) && (x >= 21 && x <= 24)) && to_bar <= 10)
            oled_data <= BLUE;
       if(((y >= 25 && y <= 28) && ((x >= 0 && x <= 20) || (x >= 25 && x <= 95))) && to_bar <= 10)
            oled_data <= WHITE;
       if((y >= 29 && y <= 34) && to_bar <= 10)
            oled_data <= BLUE;
       if(((y >= 35 && y <= 39) && ((x >= 0 && x <= 20) || (x >= 25 && x <= 95))) && to_bar <= 10)
            oled_data <= WHITE;
       if(((y >= 40 && y <= 64) && ((x >= 0 && x <= 17) || (x >= 28 && x <= 95))) && to_bar <= 10)
            oled_data <= RED;
       if(((y >= 40 && y <= 64) && ((x >= 18 && x <= 20) || (x >= 25 && x <= 27))) && to_bar <= 10)
             oled_data <= WHITE;
       if(((y >= 40 && y <= 64) && (x >= 21 && x <= 24)) && to_bar <= 10)
             oled_data <= BLUE;
     
        // France
       if(x >= 0 && x <= 32 && to_bar <= 5)
             oled_data <= BLUE;
       if(x >= 33 && x <= 61 && to_bar <= 5)
             oled_data <= WHITE;
       if(x >= 62 && x <= 95 && to_bar <= 5)
             oled_data <= RED;
            
    end
 
endmodule
