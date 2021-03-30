`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.03.2021 10:40:39
// Design Name: 
// Module Name: Draw_OLED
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


module Bars_Display(
    input [15:0]sw,
    input btnL,
    input btnR,
    input OLED_CLOCK, // 6.25 Mhz to display the border and volume levels
    input button_CLOCK,
    output reg [15:0]oled_data,
    input [6:0]x,
    input [5:0]y,
    input [4:0] to_bar
);
    
   reg [15:0] border_display, backgnd_display, high_vol, med_vol, low_vol;
   reg [6:0] ShiftLeft = 7'd37;
   reg [6:0] ShiftRight = 7'd57;
 
    always @ (posedge button_CLOCK)
    begin
     if (sw[4] == 1) begin
       if (btnR == 1 && ShiftRight < 87) begin
           ShiftRight = ShiftRight + 10;
           ShiftLeft = ShiftLeft + 10;
       end
       else if (btnL == 1 && ShiftLeft > 7) begin
           ShiftRight = ShiftRight - 10;
           ShiftLeft = ShiftLeft - 10;
       end
   end
   end
   
    always @ (posedge OLED_CLOCK)
    begin
    oled_data <= backgnd_display; 
   
    // COLOUR THEMES SELECTION 
    // sw[5], sw[6] are used to control various color themes 
        case({sw[5], sw[6]})
        
            2'b01: begin // Ocean Blue
                border_display = {5'd6, 6'd12, 5'd31};
                backgnd_display = {5'd31, 6'd63, 5'd31};
                high_vol = {5'd12, 6'd63, 5'd31};
                med_vol = {5'd6, 6'd31, 5'd31};
                low_vol = {5'd0, 6'd0, 5'd25};                        
            end
            
            2'b10:
            begin // Rose, Violet, Blue-Purple
                border_display = {5'd31, 6'd0, 5'd31};
                backgnd_display = {5'd31, 6'd50, 5'd27};
                high_vol = {5'd31, 6'd0, 5'd15};
                med_vol = {5'd31, 6'd0, 5'd31};
                low_vol = {5'd15, 6'd0, 5'd31};                 
            end
        
            2'b11:
            begin  // Purple, Brown, Grey, 
                border_display = {5'd15, 6'd15, 5'd31};
                backgnd_display = {5'd2, 6'd8, 5'd2};
                high_vol = {5'd15, 6'd15, 5'd7} ;
                med_vol = {5'd15, 6'd31, 5'd15};
                low_vol = {5'd15, 6'd15, 5'd15};                        
            end
            
            default: // The Original Red, Yellow, Green
            begin 
                border_display = {5'd31, 6'd63, 5'd31};
                backgnd_display = {5'd0, 6'd0, 5'd0};
                high_vol = {5'd31, 6'd0, 5'd0} ;
                med_vol = {5'd31, 6'd63, 5'd0};
                low_vol = {5'd0, 6'd63, 5'd0};                    
            end       
     endcase
    
   // BORDER SELECTION
   // sw[2] to turn the border ON or OFF
   // If sw[3] is OFF - thickness is of 1 pixel
   // If sw[3] is ON - thickness is of 3 pixels  
    if (sw[2] == 1) 
    begin
        if(sw[3] == 0) 
        begin
                if (x == 0 || x == 95 || y == 0 || y == 63)
                    oled_data <= border_display;
        end
        else if(sw[3] == 1)
        begin
                if (x <= 2 || x >= 93 || y <= 2 || y >= 61) 
                    oled_data <= border_display;
        end       
    end  
        
    // VOLUME BAR
    // sw[4] to turn the volume bar ON or OFF
    // If sw[4] is OFF - Volume bar does not display
    // If sw[4] is ON - Volume bar displays
    if (/*(sw[4] == 1)&& */x >= (ShiftLeft) && x <= (ShiftRight)) // 39 58
    begin
    
         if ( y >= 2 && y <= 4 && to_bar >= 15)
            oled_data <= high_vol;
            
         if ( y >= 6 && y <= 8 && to_bar >= 14)
            oled_data <= high_vol;
            
         if ( y >= 10 && y <= 12 && to_bar >= 13)
            oled_data <= high_vol;
            
         if ( y >= 14 && y <= 16 && to_bar >= 12)
            oled_data <= high_vol;
            
         if ( y >= 18  && y <= 20 && to_bar >= 11)
            oled_data <= high_vol;
            
         if ( y >= 22 && y <= 24 && to_bar >= 10)
            oled_data <= med_vol;
           
         if ( y >= 26 && y <= 28 && to_bar >= 9)
            oled_data <= med_vol;
            
         if ( y >= 30 && y <= 32 && to_bar >= 8) 
            oled_data <= med_vol;
           
         if ( y >= 34 && y <= 36 && to_bar >= 7) 
            oled_data <= med_vol;
            
         if ( y >= 38 && y <= 40 && to_bar >= 6) 
            oled_data <= med_vol;
            
         if ( y >= 42 && y <= 44 && to_bar >= 5)
            oled_data <= low_vol;
           
         if ( y >= 46 && y <= 48 && to_bar >= 4)
            oled_data <= low_vol;
           
         if ( y >= 50 && y <= 52 && to_bar >= 3) 
            oled_data <= low_vol;
           
         if ( y >= 54 && y <= 56 && to_bar >= 2)
            oled_data <= low_vol;
            
         if ( y >= 58 && y <= 60 && to_bar >= 1)
            oled_data <= low_vol;
          
         if ( y >= 61 && y <= 63 && to_bar >= 0)
             oled_data <= low_vol; 
               
    end
       
   end      
endmodule
