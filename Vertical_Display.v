`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.03.2021 19:38:23
// Design Name: 
// Module Name: Vertical_Display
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


module Vertical_Display(
                    input OLED_CLOCK,
                    input [15:0] sw, 
                    output reg [15:0] oled_data, 
                    input x, 
                    input y,
                    input [4:0] to_bar
     );
    
    
    reg [15:0] border_display, backgnd_display, high_vol, med_vol, low_vol;

    always @(posedge OLED_CLOCK)
     begin
     oled_data <= backgnd_display; 
        
        
        case ({sw[9], sw[8]})
        
        2'b01: begin //Purple,Violet,Pink
            border_display = {5'd31, 6'd0, 5'd31};
            backgnd_display = {5'd31, 6'd50, 5'd27};
            high_vol = {5'd31, 6'd0, 5'd15};
            med_vol = {5'd31, 6'd0, 5'd31};
            low_vol = {5'd15, 6'd0, 5'd31};                 
        end
        
        2'b10: begin //Blue
            border_display = {5'd6, 6'd12, 5'd31};
            backgnd_display = {5'd31, 6'd63, 5'd31};
            high_vol = {5'd12, 6'd63, 5'd31};
            med_vol = {5'd6, 6'd31, 5'd31};
            low_vol = {5'd0, 6'd0, 5'd25};                        
        end
        
        2'b11: begin //Orange, Grey, Black
            border_display = {5'd15, 6'd31, 5'd15};
            backgnd_display = {5'd31, 6'd63, 5'd31};
            high_vol = {5'd0, 6'd0, 5'd0};
            med_vol = {5'd15, 6'd31, 5'd15};
            low_vol = {5'd31, 6'd31, 5'd0}; 
        end
        
        default: begin // original volume bar theme
            border_display = {5'd31, 6'd63, 5'd31};
            backgnd_display = {5'd0, 6'd0, 5'd0};
            high_vol = {5'd31, 6'd0, 5'd0} ;
            med_vol = {5'd31, 6'd63, 5'd0};
            low_vol = {5'd0, 6'd63, 5'd0};                    
        end   
         
    endcase      
    
    // defining the individual vertical bars of the volume bar to each specific intensity level
    if (sw[15] == 1 && y > 2 && y < 61) 
    begin 
        if (x >= 87  && x <= 91  && y >= 1 && to_bar >= 15)
            oled_data <= high_vol;
            
        else if (x >= 81  && x <= 85  && y >= 5 && to_bar >= 14) 
            oled_data <= high_vol;  
                      
        else if (x >= 75  && x <= 79  && y >= 9 && to_bar >= 13)
            oled_data <= high_vol; 
                   
        else if (x >= 69  && x <= 73  && y >= 13 && to_bar >= 12) 
            oled_data <= high_vol;
            
        else if (x >= 63  && x <= 67  && y >= 17 && to_bar >= 11) 
            oled_data <= high_vol;
            
        else if (x >= 57  && x <= 61  && y >= 21  && to_bar >= 10) 
            oled_data <= med_vol;
            
        else if (x >= 51  && x <= 55  && y >= 25  && to_bar >= 9)
            oled_data <= med_vol;
            
        else if (x >= 45  && x <= 49  && y >= 29  && to_bar >= 8) 
            oled_data <= med_vol;
            
        else if (x >= 39  && x <= 43  && y >= 33  && to_bar >= 7)
            oled_data <= med_vol;
            
        else if (x >= 33  && x <= 37  && y >= 37  && to_bar >= 6) 
            oled_data <= med_vol;
            
        else if (x >= 27  && x <= 31  && y >= 41  && to_bar >= 5) 
            oled_data <= low_vol;
            
        else if (x >= 21  && x <= 25  && y >= 45  && to_bar >= 4) 
            oled_data <= low_vol;
            
        else if (x >= 15  && x <= 19  && y >= 49  && to_bar >= 3) 
            oled_data <= low_vol;
            
        else if (x >= 9  && x <= 13  && y >= 53  && to_bar >= 2) 
            oled_data <= low_vol;
            
        else if (x >= 3  && x <= 7  && y >= 57  && to_bar >= 1) 
            oled_data <= low_vol;
            
      end
      
    end
endmodule
