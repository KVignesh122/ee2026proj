`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.03.2021 18:19:04
// Design Name: 
// Module Name: Main_Menu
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


module Main_Menu(
               output reg [15:0] MENU_COLOR,
               input btnL,
               input btnR,
               input btnU,
               input btnD,
               input btnC, 
               input clk_50hz, 
               input OLED_CLOCK,
               input clk_5hz,
               input [6:0] x, 
               input [5:0] y 
    );
    
    parameter [15:0] WHITE  = 16'hFFFF;
    parameter [15:0] GREEN  = 16'h07E0;
    parameter [15:0] YELLOW = 16'hFFE0;
    parameter [15:0] RED    = 16'hF800;
    parameter [15:0] BLACK  = 16'h0000;
    parameter [15:0] BLUE   = 16'h039C;
    parameter [15:0] PURPLE = 16'hD198;
    parameter [15:0] ORANGE = 16'hFBE0;
    parameter [15:0] CYAN   = 16'h07FD;
    parameter [15:0] PINK   = 16'hFC9C;
      
    reg [15:0] MENULED = 16'b1010101010101010;
    reg [2:0] SELECT = 0;
    reg [2:0] FRAME = 0;
    
    reg [15:0] backgnd_display = 16'h0000;
      
       always @ (posedge clk_50hz)
       begin
        if((x >= 0 && x <= 45) && ((y >= 0 && y <= 1) || (y >= 33 && y <= 34))) MENU_COLOR <= GREEN; //SELECT FIRST
        else if((x >= 46 && x <= 93) && ((y >= 0 && y <= 1) || (y >= 33 && y <= 34))) MENU_COLOR <= GREEN;  //SELECT SECOND
         else if ((x >= 0 && x <= 45) && ((y >= 35 && y <= 36) || (y >= 62 && y <= 63))) MENU_COLOR <= GREEN;  //SELECT THIRD
         else if((x >= 46 && x <= 93) && ((y >= 35 && y <= 36) || (y >= 62 && y <= 63))) MENU_COLOR <= GREEN;  //SELECT FOURTH 
       
       end
/*    always @ (posedge clk_50hz)begin
          if(btnR && (SELECT == 0 || SELECT == 2))
             SELECT <= SELECT + 1;
             
          else if(btnL && (SELECT == 1 || SELECT == 3))
             SELECT <= SELECT - 1;
             
          else if(btnD && (SELECT == 0 || SELECT == 1))
             SELECT <= SELECT + 2;
             
          else if(btnU && (SELECT == 2 || SELECT == 3))
             SELECT <= SELECT - 2;
             
          else if(btnC && (SELECT == 0)) begin
             SELECT <= 5;
             MODE <= 1;
          end
          
          else if(btnC && (SELECT == 1)) begin
             SELECT <= 5;
             MODE <= 2;
          end
          
          else if(btnC && (SELECT == 2)) begin
             SELECT <= 5;
             MODE <= 3;
          end
          
          else if(btnC && (SELECT == 3)) begin
             SELECT <= 5;
             MODE <= 4;
          end
          
          else if(btnU && (SELECT == 5)) begin
             SELECT <= 0;
             MODE <= 0;
          end*/
          
        /*  end*/
          
/*    always @ (posedge CLK_5HZ) begin
       FRAME <= (FRAME==4) ? 0 : FRAME+1;
    end*//**/
      
          
    
    always @(posedge OLED_CLOCK) 
     begin    
         MENU_COLOR <= backgnd_display;
        // Display "BASIC FLAG"
        if((y == 23) && ((x >= 8 && x <= 12) || (x >= 15 && x <= 20) || (x >= 22 && x <= 26) || (x >= 28 && x <= 29) || (x >= 31 && x<= 35) || (x >= 56 && x<= 62) || (x >= 64 && x <= 65) || (x >= 72 && x <= 77) || (x >= 79 && x <= 84)))
         MENU_COLOR <= WHITE; 
        else if ((y == 24) && ((x >= 8 && x <= 13) || (x >= 15 && x <= 20) || (x >= 22 && x <= 26) || (x >= 28 && x <= 29) || (x >= 31 && x<= 35) || (x >= 56 && x<= 62) || (x >= 64 && x <= 65) || (x >= 72 && x <= 77) || (x >= 79 && x <= 84)))
         MENU_COLOR <= WHITE;
        else if ((y >= 25 && y <= 26) && ((x >= 8 && x <= 9) || (x == 13) || (x >= 15 && x <= 16) || (x >= 19 && x <= 20) || (x >= 22 && x <= 23) || (x >= 28 && x<= 29) || (x >= 31 && x<= 32) || (x >= 56 && x <= 57) || (x >= 64 && x <= 65) || (x >= 72 && x <= 73) || (x >= 76 && x <= 77) || (x >= 79 && x <= 80)))
         MENU_COLOR <= WHITE;
        else if ((y >= 27 && y <= 28) && ((x >= 8 && x <= 13) || (x >= 15 && x <= 20) || (x >= 22 && x <= 26) || (x >= 28 && x <= 29) || (x >= 31 && x<= 32) || (x >= 56 && x<= 62) || (x >= 64 && x <= 65) || (x >= 72 && x <= 77) || (x >= 79 && x <= 80) || (x >= 82 && x <= 84)))
         MENU_COLOR <= WHITE;
        else if ((y >= 29 && y <= 30) && ((x >= 8 && x <= 9) || (x == 13) || (x >= 15 && x <= 16) || (x >= 19 && x <= 20) || (x >= 25 && x <= 26) || (x >= 28 && x<= 29) || (x >= 31 && x<= 32) || (x >= 56 && x <= 57) || (x >= 64 && x <= 65) || (x >= 72 && x <= 73) || (x >= 76 && x <= 77) || (x >= 79 && x <= 80) || (x >= 83 && x <= 84))) 
         MENU_COLOR <= WHITE;
        else if ((y >= 31 && y <= 32) && ((x >= 8 && x <= 13) || (x >= 15 && x <= 16) || (x >= 19 && x <= 20) || (x >= 22 && x <= 26) || (x >= 28 && x <= 29) || (x >= 31 && x <= 35) || (x >= 56 && x <= 57) || (x >=  64 && x <= 70) || (x >= 72 && x <= 73) || (x >= 76 && x <= 77) ||(x >= 79 && x <= 84)))
         MENU_COLOR <= WHITE;
         
        // Display "DICE DASH" 
        else if ((y >= 55 && y <= 56) && ((x >= 11 && x <= 16) || (x >= 18 && x <= 19) || (x >= 21 && x <= 25) || (x >= 27 && x <= 32) || (x >= 56 && x <= 61) || (x >= 63 && x <= 68) || (x >= 70 && x <= 74) || (x >= 76 && x <= 77) || (x >= 81 && x <= 82))) 
         MENU_COLOR <= WHITE;
        else if ((y >= 57 && y <= 58) && ((x >= 11 && x <= 12) || (x == 16) || (x >= 18 && x <= 19) || (x >= 21 && x <= 22) || (x >= 27 && x <= 28) || (x >= 56 && x <= 57) || (x == 61) || (x >= 63 && x <= 64) || (x >= 67 && x <= 68) || (x >= 70 && x <= 71) || (x >= 76 && x <= 77) || (x >= 81 && x <= 82)))
         MENU_COLOR <= WHITE;
        else if ((y >= 59 && y <= 60) && ((x >= 11 && x <= 12) || (x == 16) || (x >= 18 && x <= 19) || (x >= 21 && x <= 22) || (x >= 27 && x <= 32) || (x >= 56 && x <= 57) || (x == 61)  || (x >= 63 && x <= 68) || (x >= 70 && x <= 74) || (x >= 76 && x <= 82))) 
         MENU_COLOR <= WHITE;
        else if  ((y >= 61 && y <= 62) && ((x >= 11 && x <= 12) || (x == 16) || (x >= 18 && x <= 19) || (x >= 21 && x <= 22) || (x >= 27 && x <= 28) || (x >= 56 && x <= 57) || (x == 61)  || (x >= 63 && x <= 64) || (x >= 67 && x <= 69) || (x >= 73 && x <= 74) || (x >= 76 && x <= 77) || (x >= 81 && x <= 82)))
         MENU_COLOR <= WHITE;
        else if ((y >= 63 && y <= 64) && ((x >= 11 && x <= 16) || (x >= 18 && x <= 19) || (x >= 21 && x <= 25) || (x >= 27 && x <= 32) || (x >= 56 && x <= 61) || (x >= 63 && x <= 64) || (x >= 67 && x <= 68) || (x >= 70 && x <= 74) || (x >= 76 && x <= 77) || (x >= 81 && x <= 82)))
         MENU_COLOR <= WHITE;
         
         // BASIC AND FLAG Icon
         else if((y == 3) && ((x ==15) || (x >= 29 && x <= 31))) 
          MENU_COLOR <= RED;
         else if((y >= 4 && y <= 5) && ((x >= 15 && x <= 16) || (x >= 29 && x <= 31) || (x >= 64 && x <= 78)))
          MENU_COLOR <= RED;
         else if((y == 6) && ((x == 13) || (x == 16) || (x >= 29 && x <= 31) || (x >= 64 && x <= 78)))
            MENU_COLOR <= RED;
         else if((y >= 7 && y <= 8) && ((x >= 13 && x <= 14) || (x == 16) || (x >= 29 && x <= 31) || (x >= 64 && x <= 66) || (x == 78)))
            MENU_COLOR <= RED;
          else if((y == 9) && ((x == 14) || (x == 16) || (x >= 29 && x <= 31) || (x >= 64 && x <= 66) || (x == 78)))
            MENU_COLOR <= RED;
          else if((y >= 10 && y <= 12) && ((x >= 11 && x <= 12) || (x == 14) || (x == 16) || (x >= 29 && x <= 31) || (x >= 64 && x <= 66) || (x == 78)))
            MENU_COLOR <= RED;
          else if((y == 13) && ((x == 14) || (x == 16) || (x >= 64 && x <= 66) || (x == 78)))
            MENU_COLOR <= RED;
          else if((y >= 14 && y <= 15) && (((x >= 13 && x <= 14) || (x == 16) || (x >= 29 && x <= 31) || (x >= 64 && x <= 78))))
            MENU_COLOR <= RED;
          else if((y == 16) && (((x == 13) || (x == 16) || (x >= 29 && x <= 31) || (x >= 64 && x <= 66))))
            MENU_COLOR <= RED;
          else if ((y == 17) && ((x == 15) || (x == 16) || (x >= 64 && x <= 66)))
            MENU_COLOR <= RED;
          else if ((y >= 18 && y <= 19) && ((x == 15) || (x >= 29 && x <= 31) || (x >= 64 && x <= 66)))
            MENU_COLOR <= RED; 
          else if((y == 20) && ((x >= 61 && x <= 69) || (x >= 29 && x <= 31)))
            MENU_COLOR <= RED;
            
         // DICE AND DASH Icon 
         else if((y >= 37 && y <= 39) && ((x >= 16 && x <= 26) || (x >= 70 && x <= 72)))
           MENU_COLOR <= RED;
         else if((y >= 40 && y <= 42) && ((x >= 16 && x <= 17) || (x >= 25 && x <= 26)))
            MENU_COLOR <= RED;
         else if((y >= 43 && y <= 45) && ((x >= 16 && x <= 17) || (x >= 19 && x <= 20) || (x >= 22 && x <= 23) || (x >= 25 && x <= 26)))
            MENU_COLOR <= RED;
         else if((y >= 46 && y <= 49) && ((x >= 16 && x <= 17) || (x >= 25 && x <= 26)))
            MENU_COLOR <= RED;
         else if((y >= 50 && y <= 51) && ((x >= 16 && x <= 26)))
            MENU_COLOR <= RED;
         else if((y >= 41 && y <= 42) && ((x == 71) || (x == 75)))
            MENU_COLOR <= RED;
         else if((y == 43) && ((x >= 68 && x <= 75)))
            MENU_COLOR <= RED;  
         else if((y >= 44 && y <= 46) && ((x == 68) || (x == 71)))
            MENU_COLOR <= RED;
         else if((y >= 47 && y <= 49) && ((x >= 70 && x <= 72)))
            MENU_COLOR <= RED;
         else if((y >= 50 && y <= 51) && ((x >= 16 && x <= 26) || (x == 70) || (x == 72)))
            MENU_COLOR <= RED;
         
      /*  case(FRAME)
      3'b000: begin


           if((Y == NO5Y-4 || Y == NO5Y-1 || Y == NO5Y+2 || Y == NO5Y+5 || Y == NO5Y+8) && X >= NO5X +19 && X <= NO5X+24) MENU_COLOR = RED; //MICROPHONE
      else if(Y >= NO5Y-3 && Y <= NO5Y+7 && (X == NO5X +18 || X == NO5X+20 || X == NO5X+23 || X == NO5X+25)) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+9 || Y == NO5Y+10) && X >= NO5X +21 && X <= NO5X+22) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+11) && X >= NO5X +18 && X <= NO5X+25) MENU_COLOR = RED; //MICROPHONE
      
      else if((Y == NO5Y|| Y == NO5Y+3) && X == NO5X) MENU_COLOR = RED; //WAVE 1
      else if((Y == NO5Y+1|| Y == NO5Y+2) && X == NO5X+1) MENU_COLOR = RED; //WAVE 1
      
      else if((Y == NO5Y-1 || Y == NO5Y+4) && X == NO5X+3) MENU_COLOR = RED; //WAVE 2
      else if((Y >= NO5Y && Y <= NO5Y+3) && X == NO5X+4) MENU_COLOR = RED; //WAVE 2


      else if(Y == NO6Y     && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 1 && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 2 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 3 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 4 && X >= NO6X && X <= NO6X+39) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 5 && X >= NO6X && X <= NO6X+39) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 6 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 7 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 8 && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 9 && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
      
      else if(Y == NO7Y && ((X >= NO7X && X <= NO7X+4)||(X >= NO7X+11 && X <= NO7X+15))) MENU_COLOR = RED; //EYES
      
      else if(((Y == NO7Y+6)||(Y==NO7Y+9)) && (X >= NO7X+5 && X <= NO7X+9)) MENU_COLOR = RED; //MOUTH SMALL
      else if((Y >= NO7Y+6 && Y<=NO7Y+9) && (X == NO7X+5 || X == NO7X+9)) MENU_COLOR = RED; 
 
      else if(Y >= NO8Y+1 && Y <= NO8Y+6 && (X == NO8X || X == NO8X+3)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y+1 && (X >= NO8X && X <= NO8X+3)) MENU_COLOR = RED;
      else if(Y >= NO8Y+5 && Y <= NO8Y+6 && (X== NO8X-1 || X == NO8X+2)) MENU_COLOR = RED;
      
      else if(Y >= NO8Y +3 && Y <= NO8Y+8 && X == NO8X+7 ) MENU_COLOR = GREEN; //SYMBOL2
      else if(Y == NO8Y +3 && (X >= NO8X+7 && X <= NO8X+9)) MENU_COLOR = GREEN;
      else if(Y >= NO8Y+7 && Y <= NO8Y+8 && X== NO8X+6) MENU_COLOR = GREEN;

      else if(Y >= NO8Y+2 && Y <= NO8Y+7 && (X == NO8X+15 || X == NO8X+18)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y+2 && (X >= NO8X+15 && X <= NO8X+18)) MENU_COLOR = RED;
      else if(Y >= NO8Y+6 && Y <= NO8Y+7 && (X== NO8X+14 || X == NO8X+17)) MENU_COLOR = RED;

      else if(Y >= NO8Y +3 && Y <= NO8Y+8 && X == NO8X+23 ) MENU_COLOR = GREEN; //SYMBOL2
      else if(Y == NO8Y +3 && (X >= NO8X+23 && X <= NO8X+25)) MENU_COLOR = GREEN;
      else if(Y >= NO8Y+7 && Y <= NO8Y+8 && X== NO8X+22) MENU_COLOR = GREEEN;*/
      
/*      3'b001: begin
        
           if((Y == NO5Y-4 || Y == NO5Y-1 || Y == NO5Y+2 || Y == NO5Y+5 || Y == NO5Y+8) && X >= NO5X +19 && X <= NO5X+24) MENU_COLOR = RED; //MICROPHONE
      else if(Y >= NO5Y-3 && Y <= NO5Y+7 && (X == NO5X +18 || X == NO5X+20 || X == NO5X+23 || X == NO5X+25)) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+9 || Y == NO5Y+10) && X >= NO5X +21 && X <= NO5X+22) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+11) && X >= NO5X +18 && X <= NO5X+25) MENU_COLOR = RED; //MICROPHONE
  
      else if((Y == NO5Y|| Y == NO5Y+3) && X == NO5X) MENU_COLOR = RED; //WAVE 1
      else if((Y == NO5Y+1|| Y == NO5Y+2) && X == NO5X+1) MENU_COLOR = RED; //WAVE 1
     
      else if((Y == NO5Y-1 || Y == NO5Y+4) && X == NO5X+3) MENU_COLOR = RED; //WAVE 2
      else if((Y >= NO5Y && Y <= NO5Y+3) && X == NO5X+4) MENU_COLOR = RED; //WAVE 2
      
      else if((Y == NO5Y-3 || Y == NO5Y+6) && X == NO5X+6) MENU_COLOR = RED; //WAVE 3
      else if((Y == NO5Y-2 || Y == NO5Y+5) && X == NO5X+7) MENU_COLOR = RED; //WAVE 3
      else if((Y >= NO5Y-1 && Y <= NO5Y+4) && X == NO5X+8) MENU_COLOR = RED; //WAVE 3
   
      else if(Y == NO6Y     && X >= NO6X && X <= NO6X+7) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 1 && X >= NO6X && X <= NO6X+7) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 2 && X >= NO6X && X <= NO6X+7) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 3 && X >= NO6X && X <= NO6X+7) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 4 && X >= NO6X && X <= NO6X+7) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 5 && X >= NO6X && X <= NO6X+7) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 6 && X >= NO6X && X <= NO6X+7) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 7 && X >= NO6X && X <= NO6X+7) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 8 && X >= NO6X && X <= NO6X+7) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 9 && X >= NO6X && X <= NO6X+7) MENU_COLOR = GREEN;

      else if(Y == NO7Y && ((X >= NO7X && X <= NO7X+4)||(X >= NO7X+11 && X <= NO7X+15))) MENU_COLOR = RED; //EYES
      
      else if(((Y == NO7Y+6)||(Y==NO7Y+9)) && (X >= NO7X+5 && X <= NO7X+9)) MENU_COLOR = RED; //MOUTH SMALL
      else if((Y >= NO7Y+6 && Y<=NO7Y+9) && (X == NO7X+5 || X == NO7X+9)) MENU_COLOR = RED; 
      
      else if(Y == NO7Y+11 && (X == NO7X+5 || X == NO7X+7 || X == NO7X+9)) MENU_COLOR = RED; //WIND
      else if(Y == NO7Y+12 && (X == NO7X+4 || X == NO7X+7 || X == NO7X+10)) MENU_COLOR = RED; //WIND
      else if(Y == NO7Y+13 && (X == NO7X+3 || X == NO7X+7 || X == NO7X+11)) MENU_COLOR = RED; //WIND


      else if(Y >= NO8Y && Y <= NO8Y+5 && (X == NO8X || X == NO8X+3)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y && (X >= NO8X && X <= NO8X+3)) MENU_COLOR = RED;
      else if(Y >= NO8Y+4 && Y <= NO8Y+5 && (X== NO8X-1 || X == NO8X+2)) MENU_COLOR = RED;

      end
      
      3'b010: begin

           if((Y == NO5Y-4 || Y == NO5Y-1 || Y == NO5Y+2 || Y == NO5Y+5 || Y == NO5Y+8) && X >= NO5X +19 && X <= NO5X+24) MENU_COLOR = RED; //MICROPHONE
      else if(Y >= NO5Y-3 && Y <= NO5Y+7 && (X == NO5X +18 || X == NO5X+20 || X == NO5X+23 || X == NO5X+25)) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+9 || Y == NO5Y+10) && X >= NO5X +21 && X <= NO5X+22) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+11) && X >= NO5X +18 && X <= NO5X+25) MENU_COLOR = RED; //MICROPHONE
     
      else if((Y == NO5Y|| Y == NO5Y+3) && X == NO5X) MENU_COLOR = RED; //WAVE 1
      else if((Y == NO5Y+1|| Y == NO5Y+2) && X == NO5X+1) MENU_COLOR = RED; //WAVE 1
     
      else if((Y == NO5Y-1 || Y == NO5Y+4) && X == NO5X+3) MENU_COLOR = RED; //WAVE 2
      else if((Y >= NO5Y && Y <= NO5Y+3) && X == NO5X+4) MENU_COLOR = RED; //WAVE 2
      
      else if((Y == NO5Y-3 || Y == NO5Y+6) && X == NO5X+6) MENU_COLOR = RED; //WAVE 3
      else if((Y == NO5Y-2 || Y == NO5Y+5) && X == NO5X+7) MENU_COLOR = RED; //WAVE 3
      else if((Y >= NO5Y-1 && Y <= NO5Y+4) && X == NO5X+8) MENU_COLOR = RED; //WAVE 3
      
      else if((Y == NO5Y-6 || Y == NO5Y+9) && X == NO5X+9) MENU_COLOR = RED; //WAVE 4
      else if((Y == NO5Y-5 || Y == NO5Y+8) && X == NO5X+10) MENU_COLOR = RED; //WAVE 4
      else if((Y == NO5Y-4 || Y == NO5Y+7) && X == NO5X+11) MENU_COLOR = RED; //WAVE 4
      else if((Y >= NO5Y-3 && Y <= NO5Y+6) && X == NO5X+12) MENU_COLOR = RED; //WAVE 4




      else if(Y == NO6Y     && X >= NO6X && X <= NO6X+15) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 1 && X >= NO6X && X <= NO6X+15) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 2 && X >= NO6X && X <= NO6X+15) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 3 && X >= NO6X && X <= NO6X+15) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 4 && X >= NO6X && X <= NO6X+15) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 5 && X >= NO6X && X <= NO6X+15) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 6 && X >= NO6X && X <= NO6X+15) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 7 && X >= NO6X && X <= NO6X+15) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 8 && X >= NO6X && X <= NO6X+15) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 9 && X >= NO6X && X <= NO6X+15) MENU_COLOR = GREEN;

      else if(Y == NO7Y && ((X >= NO7X && X <= NO7X+4)||(X >= NO7X+11 && X <= NO7X+15))) MENU_COLOR = RED; //EYES
      
      else if(((Y == NO7Y+6)||(Y==NO7Y+9)) && (X >= NO7X+5 && X <= NO7X+9)) MENU_COLOR = RED; //MOUTH SMALL
      else if((Y >= NO7Y+6 && Y<=NO7Y+9) && (X == NO7X+5 || X == NO7X+9)) MENU_COLOR = RED; 
      
      else if(Y == NO7Y+13 && (X == NO7X+3 || X == NO7X+7 || X == NO7X+11)) MENU_COLOR = RED; //WIND 2
      else if(Y == NO7Y+14 && (X == NO7X+2 || X == NO7X+7 || X == NO7X+12)) MENU_COLOR = RED; //WIND 2
      else if(Y == NO7Y+15 && (X == NO7X+1 ||  X == NO7X+13)) MENU_COLOR = RED; //WIND 2


      else if(Y >= NO8Y-1 && Y <= NO8Y+4 && (X == NO8X || X == NO8X+3)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y-1 && (X >= NO8X && X <= NO8X+3)) MENU_COLOR = RED;
      else if(Y >= NO8Y+3 && Y <= NO8Y+4 && (X== NO8X-1 || X == NO8X+2)) MENU_COLOR = RED;
      
      else if(Y >= NO8Y +4 && Y <= NO8Y+9 && X == NO8X+7 ) MENU_COLOR = GREEN; //SYMBOL2
      else if(Y == NO8Y +4 && (X >= NO8X+7 && X <= NO8X+9)) MENU_COLOR = GREEN;
      else if(Y >= NO8Y+8 && Y <= NO8Y+9 && X== NO8X+6) MENU_COLOR = GREEN;

      end
      
      3'b011: begin
           if((Y == NO5Y-4 || Y == NO5Y-1 || Y == NO5Y+2 || Y == NO5Y+5 || Y == NO5Y+8) && X >= NO5X +19 && X <= NO5X+24) MENU_COLOR = RED; //MICROPHONE
      else if(Y >= NO5Y-3 && Y <= NO5Y+7 && (X == NO5X +18 || X == NO5X+20 || X == NO5X+23 || X == NO5X+25)) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+9 || Y == NO5Y+10) && X >= NO5X +21 && X <= NO5X+22) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+11) && X >= NO5X +18 && X <= NO5X+25) MENU_COLOR = RED; //MICROPHONE
          
      else if(Y == NO6Y     && X >= NO6X && X <= NO6X+23) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 1 && X >= NO6X && X <= NO6X+23) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 2 && X >= NO6X && X <= NO6X+23) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 3 && X >= NO6X && X <= NO6X+23) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 4 && X >= NO6X && X <= NO6X+23) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 5 && X >= NO6X && X <= NO6X+23) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 6 && X >= NO6X && X <= NO6X+23) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 7 && X >= NO6X && X <= NO6X+23) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 8 && X >= NO6X && X <= NO6X+23) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 9 && X >= NO6X && X <= NO6X+23) MENU_COLOR = GREEN;

      else if(Y == NO7Y && ((X >= NO7X && X <= NO7X+4)||(X >= NO7X+11 && X <= NO7X+15))) MENU_COLOR = RED; //EYES
      
      else if(((Y == NO7Y+4)||(Y==NO7Y+11)) && (X >= NO7X+5 && X <= NO7X+10)) MENU_COLOR = RED; //MOUTH BIG
      else if((Y >= NO7Y+5 && Y<=NO7Y+10) && (X == NO7X+4 || X == NO7X+11)) MENU_COLOR = RED; 
      


      else if(Y >= NO8Y+1 && Y <= NO8Y+6 && (X == NO8X || X == NO8X+3)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y+1 && (X >= NO8X && X <= NO8X+3)) MENU_COLOR = RED;
      else if(Y >= NO8Y+5 && Y <= NO8Y+6 && (X== NO8X-1 || X == NO8X+2)) MENU_COLOR = RED;
      
      else if(Y >= NO8Y +3 && Y <= NO8Y+8 && X == NO8X+7 ) MENU_COLOR = GREEN; //SYMBOL2
      else if(Y == NO8Y +3 && (X >= NO8X+7 && X <= NO8X+9)) MENU_COLOR = GREEN;
      else if(Y >= NO8Y+7 && Y <= NO8Y+8 && X== NO8X+6) MENU_COLOR = GREEN;

      else if(Y >= NO8Y+2 && Y <= NO8Y+7 && (X == NO8X+15 || X == NO8X+18)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y+2 && (X >= NO8X+15 && X <= NO8X+18)) MENU_COLOR = RED;
      else if(Y >= NO8Y+6 && Y <= NO8Y+7 && (X== NO8X+14 || X == NO8X+17)) MENU_COLOR = RED;


      end
      
      3'b100: begin
           if((Y == NO5Y-4 || Y == NO5Y-1 || Y == NO5Y+2 || Y == NO5Y+5 || Y == NO5Y+8) && X >= NO5X +19 && X <= NO5X+24) MENU_COLOR = RED; //MICROPHONE
      else if(Y >= NO5Y-3 && Y <= NO5Y+7 && (X == NO5X +18 || X == NO5X+20 || X == NO5X+23 || X == NO5X+25)) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+9 || Y == NO5Y+10) && X >= NO5X +21 && X <= NO5X+22) MENU_COLOR = RED; //MICROPHONE
      else if((Y == NO5Y+11) && X >= NO5X +18 && X <= NO5X+25) MENU_COLOR = RED; //MICROPHONE
      
      else if((Y == NO5Y|| Y == NO5Y+3) && X == NO5X) MENU_COLOR = RED; //WAVE 1
      else if((Y == NO5Y+1|| Y == NO5Y+2) && X == NO5X+1) MENU_COLOR = RED; //WAVE 1

      
      else if(Y == NO6Y     && X >= NO6X && X <= NO6X+31) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 1 && X >= NO6X && X <= NO6X+31) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 2 && X >= NO6X && X <= NO6X+31) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 3 && X >= NO6X && X <= NO6X+31) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 4 && X >= NO6X && X <= NO6X+31) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 5 && X >= NO6X && X <= NO6X+31) MENU_COLOR = BLUE;
      else if(Y == NO6Y + 6 && X >= NO6X && X <= NO6X+31) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 7 && X >= NO6X && X <= NO6X+31) MENU_COLOR = YELLOW;
      else if(Y == NO6Y + 8 && X >= NO6X && X <= NO6X+31) MENU_COLOR = GREEN;
      else if(Y == NO6Y + 9 && X >= NO6X && X <= NO6X+31) MENU_COLOR = GREEN;

      else if(Y == NO7Y && ((X >= NO7X && X <= NO7X+4)||(X >= NO7X+11 && X <= NO7X+15))) MENU_COLOR = RED; //EYES
      
      else if(((Y == NO7Y+6)||(Y==NO7Y+10)) && (X >= NO7X+6 && X <= NO7X+9)) MENU_COLOR = RED; //MOUTH MEDIUM
      else if((Y >= NO7Y+6 && Y<=NO7Y+9) && (X == NO7X+5 || X == NO7X+10)) MENU_COLOR = RED; 

      else if(Y >= NO8Y && Y <= NO8Y+5 && (X == NO8X || X == NO8X+3)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y && (X >= NO8X && X <= NO8X+3)) MENU_COLOR = RED;
      else if(Y >= NO8Y+4 && Y <= NO8Y+5 && (X== NO8X-1 || X == NO8X+2)) MENU_COLOR = RED;
      
      else if(Y >= NO8Y +5 && Y <= NO8Y+10 && X == NO8X+7 ) MENU_COLOR = GREEN; //SYMBOL2
      else if(Y == NO8Y +5 && (X >= NO8X+7 && X <= NO8X+9)) MENU_COLOR = GREEN;
      else if(Y >= NO8Y+9 && Y <= NO8Y+10 && X== NO8X+6) MENU_COLOR = GREEN;

      else if(Y >= NO8Y && Y <= NO8Y+5 && (X == NO8X+15 || X == NO8X+18)) MENU_COLOR = RED; //SYMBOL1
      else if(Y == NO8Y && (X >= NO8X+15 && X <= NO8X+18)) MENU_COLOR = RED;
      else if(Y >= NO8Y+4 && Y <= NO8Y+5 && (X== NO8X+14 || X == NO8X+17)) MENU_COLOR = RED;

      else if(Y >= NO8Y +4 && Y <= NO8Y+9 && X == NO8X+23 ) MENU_COLOR = GREEN; //SYMBOL2
      else if(Y == NO8Y +4 && (X >= NO8X+23 && X <= NO8X+25)) MENU_COLOR = GREEN;
      else if(Y >= NO8Y+8 && Y <= NO8Y+9 && X== NO8X+22) MENU_COLOR = GREEN;
      end
      default: begin
                         if((Y == NO5Y-4 || Y == NO5Y-1 || Y == NO5Y+2 || Y == NO5Y+5 || Y == NO5Y+8) && X >= NO5X +19 && X <= NO5X+24) MENU_COLOR = RED; //MICROPHONE
                    else if(Y >= NO5Y-3 && Y <= NO5Y+7 && (X == NO5X +18 || X == NO5X+20 || X == NO5X+23 || X == NO5X+25)) MENU_COLOR = RED; //MICROPHONE
                    else if((Y == NO5Y+9 || Y == NO5Y+10) && X >= NO5X +21 && X <= NO5X+22) MENU_COLOR = RED; //MICROPHONE
                    else if((Y == NO5Y+11) && X >= NO5X +18 && X <= NO5X+25) MENU_COLOR = RED; //MICROPHONE
                    
                    else if((Y == NO5Y|| Y == NO5Y+3) && X == NO5X) MENU_COLOR = RED; //WAVE 1
                    else if((Y == NO5Y+1|| Y == NO5Y+2) && X == NO5X+1) MENU_COLOR = RED; //WAVE 1
                    
                    else if((Y == NO5Y-1 || Y == NO5Y+4) && X == NO5X+3) MENU_COLOR = RED; //WAVE 2
                    else if((Y >= NO5Y && Y <= NO5Y+3) && X == NO5X+4) MENU_COLOR = RED; //WAVE 2
      
      
                    else if(Y == NO6Y     && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
                    else if(Y == NO6Y + 1 && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
                    else if(Y == NO6Y + 2 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
                    else if(Y == NO6Y + 3 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
                    else if(Y == NO6Y + 4 && X >= NO6X && X <= NO6X+39) MENU_COLOR = BLUE;
                    else if(Y == NO6Y + 5 && X >= NO6X && X <= NO6X+39) MENU_COLOR = BLUE;
                    else if(Y == NO6Y + 6 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
                    else if(Y == NO6Y + 7 && X >= NO6X && X <= NO6X+39) MENU_COLOR = YELLOW;
                    else if(Y == NO6Y + 8 && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
                    else if(Y == NO6Y + 9 && X >= NO6X && X <= NO6X+39) MENU_COLOR = GREEN;
                    
                    else if(Y == NO7Y && ((X >= NO7X && X <= NO7X+4)||(X >= NO7X+11 && X <= NO7X+15))) MENU_COLOR = RED; //EYES
                    
                    else if(((Y == NO7Y+6)||(Y==NO7Y+9)) && (X >= NO7X+5 && X <= NO7X+9)) MENU_COLOR = RED; //MOUTH SMALL
                    else if((Y >= NO7Y+6 && Y<=NO7Y+9) && (X == NO7X+5 || X == NO7X+9)) MENU_COLOR = RED; 
                    end*/
           /* endcase*/
     end
     
endmodule
