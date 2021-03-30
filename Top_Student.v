`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
//
//  FILL IN THE FOLLOWING INFORMATION:
//
//  LAB SESSION DAY : THURSDAY A.M.
//
//  STUDENT A NAME: Vignesh Kumaravel
//  STUDENT A MATRICULATION NUMBER: A0218549U
//
//  STUDENT B NAME: Kishor Kumar Haribaskar
//  STUDENT B MATRICULATION NUMBER: A0218445A
//
//////////////////////////////////////////////////////////////////////////////////


module Top_Student(
    input  J_MIC3_Pin3,   // Connect from this signal to Audio_Capture.v
    output J_MIC3_Pin1,   // Connect to this signal from Audio_Capture.v
    output J_MIC3_Pin4,   // Connect to this signal from Audio_Capture.v
    input CLOCK,          // 100 MHZ CLOCK
    output [15:0] LED,
    input [15:0] sw,
    input btnC,
    input btnL, 
    input btnR,
    input btnU,
    input btnD,
    output [7:0] JC,
    output [3:0] an,
    output [7:0] seg
    );
   
    // Coordinates
    wire [6:0] x;
    wire [5:0] y;
    
    
    
    
    
    // To switch between different screens
    reg [2:0] MODE = 3'd4;
    
    
    
    
    // Wires for Mic
    wire [11:0] mic_in;
    wire clk5Hz;
    wire clk381Hz;
    wire clk10Hz;
    wire [11:0] maxA;
    wire [7:0] ch1Val;
    wire [7:0] ch2Val;
    wire [7:0] ch3Val;
    wire [7:0] ch4Val;
    wire [4:0] to_bar;
    
    
    
    // Clock Frequencies
    wire my_20KHz_clk;
    wire clk6p25mhz;
    wire CLK_Debounce; 
    
    Timer CLOCK_20khz(CLOCK, my_20KHz_clk, 32'd2499);
    Timer CLOCK_6p25Mhz(CLOCK, clk6p25mhz, 32'd7);
    Timer CLOCK_debounce(CLOCK, CLK_Debounce, 32'd999999);  // 50Hz // Debounce
    Timer CLOCK_5hz(CLOCK, clk5Hz, 32'd9999999);
    Timer CLOCK_381hz(CLOCK, clk381Hz, 32'd131233);
     
     
     
     
     
    // Debounce Signal
    wire reset;
    wire buttonL, buttonR, buttonC, buttonU, buttonD;
    
    Debounce pulse(CLK_Debounce, btnC, buttonC);
    Debounce pulse1(CLK_Debounce, btnL, buttonL);
    Debounce pulse2(CLK_Debounce, btnR, buttonR);
    Debounce pulse3(CLK_Debounce, btnU, buttonU);
    Debounce pulse4(CLK_Debounce, btnD, buttonD);
    
    
/*    wire L, R, C, U, D;
            generate_pulse left(CLOCK, btnL, L);
            generate_pulse right(CLOCK, btnR, R);
            generate_pulse mid(CLOCK, btnC, C);
            generate_pulse up(CLOCK, btnU, U);
            generate_pulse down(CLOCK, btnD, D);*/
    // Debounces the pushbutton controlling MID
        assign reset = (MODE == 1) ? buttonC : 0;
   
   
   
   
    
   //  Determine Levels
   getMax maxval(my_20KHz_clk, mic_in, maxA);
   ledDisplay bars(maxA, mic_in, my_20KHz_clk, clk5Hz, sw[1:0], LED[15:0], ch1Val, ch2Val, ch3Val, ch4Val , to_bar);
   
   // 7 seg Display
   segment num(clk381Hz, ch1Val, ch2Val, ch3Val, ch4Val, an, seg);
    
    
    
    
    
    // Wires for OLED
    wire frame_begin, sending_pixels, sample_pixel;
    wire [12:0] pixel_index;
    wire [4:0] teststate;
    
    reg [15:0] OLED_data;
      
    //Welcome Screen Display
    wire [15:0] oled_welcome;
    
    // Menu Display
    wire [15:0] oled_menu; 
    
    // Country Flag Display
    wire [15:0] oled_flag;
    
    // Original Volume Display
    wire [15:0] oled_bars;
    
    //Circle Display
    wire [15:0] led_circle;
    wire [6:0] seg_circle;
    wire [3:0] an_circle;
    wire [15:0] oled_circle;
    
    //Vertical Bar Display
    wire [15:0] led_bar;
    wire [6:0] seg_bar;
    wire [3:0] an_bar;
    wire [15:0] oled_vertical;
    
    Oled_Display test (
                    .clk(clk6p25mhz),
                    .reset(reset),
                    .frame_begin(frame_begin), 
                    .sending_pixels(sending_pixels),
                    .sample_pixel(sample_pixel), 
                    .pixel_index(pixel_index), 
                    .pixel_data(OLED_data), 
                    .cs(JC[0]), 
                    .sdin(JC[1]), 
                    .sclk(JC[3]), 
                    .d_cn(JC[4]), 
                    .resn(JC[5]), 
                    .vccen(JC[6]),
                    .pmoden(JC[7]),
                    .teststate(teststate)
                    );
                      
   Audio_Capture microphone(
                        .CLK(CLOCK),                  // 100MHz clock
                        .cs(my_20KHz_clk),                   // sampling clock, 20kHz
                        .MISO(J_MIC3_Pin3),                 // J_MIC3_Pin3, serial mic input
                        .clk_samp(J_MIC3_Pin1),            // J_MIC3_Pin1
                        .sclk(J_MIC3_Pin4),            // J_MIC3_Pin4, MIC3 serial clock
                        .sample(mic_in)     // 12-bit audio sample data
                        );
 
    
    
  ////////////////////////////////////////  FRONT PAGE  //////////////////////////////////////////////////////////////                          
 
   Introduction_Display MAIN_WELCOME_DISPLAY(
                        .OLED_CLOCK(clk6p25mhz),
                        .sw(sw),
                        .x(x), 
                        .y(y),
                        .oled_data(oled_welcome)
                         );     
                         
  ///////////////////////////////////////  MAIN MENU DISPLAY  ///////////////////////////////////////////////////////     
  
    Main_Menu MENU_DISPLAY(
                   .MENU_COLOR(oled_menu),
                   .btnL(buttonL),
                   .btnR(buttonR),
                   .btnU(buttonU),
                   .btnD(buttonD),
                   .btnC(buttonC),
                   .x(x),
                   .y(y),
                   .clk_50hz(CLK_Debounce), 
                   .OLED_CLOCK(clk6p25mhz),
                   .clk_5hz(clk5Hz)
                    );
   
   ///////////////////////////////////////////////  FEATURE 1 ////////////////////////////////////////////////////////
  
    Bars_Display SOUNDBAR_DISPLAY( 
                            .sw(sw),
                            .btnL(buttonL),
                            .btnR(buttonR),
                            .OLED_CLOCK(clk6p25mhz),
                            .button_CLOCK(CLK_Debounce), 
                            .oled_data(oled_bars),
                            .x(x),
                            .y(y),
                            .to_bar(to_bar)
                              );

    Vertical_Display VERTICAL_SOUNDBAR_DISPLAY(
                            .OLED_CLOCK(clk6p25mhz),
                            .sw(sw), 
                            .oled_data(oled_vertical), 
                            .x(x), 
                            .y(y),
                            .to_bar(to_bar)
                            );     
        
    Circle_Display CIRCLE_SOUNDBAR_DISPLAY(
                          .OLED_CLOCK(clk6p25mhz),
                          .sw(sw),  
                          .oled_data(oled_circle),
                          .x(x), 
                          .y(y),
                          .to_bar(to_bar)
                          );  
                                            
    /////////////////////////////////////////////  FEATURE 2 ///////////////////////////////////////////////////////                                

    Country_Flag_Display(
                         .sw(sw),
                         .OLED_CLOCK(clk6p25mhz),
                         .oled_data(oled_flag),
                         .x(x), 
                         .y(y),
                         .to_bar(to_bar)
                        );
                                             
    ////////////////////////////////////////////// FEATURE 3 /////////////////////////////////////////////////////        
    
   /* Dice DICE_DISPLAY(
   
   
                       ); */
    
    /////////////////////////////////////////////  FEATURE 4 ////////////////////////////////////////////////////            
      
/*   Car_Rush GAME(
  
  
                 ); */
        
    /////////////////////////////////////////////////////////////////////////////////////////////////////////////                    
    
     Coordinate_System COORDINATE_SYSTEM(
                                 .pixel_index(pixel_index),
                                 .x(x),
                                 .y(y)
                                 );
    
    ///////////////////////////////////////////////////////////////////////////////////////////////////////////////                    
            
        always @(*) begin
                 case (MODE) // different display types for representing volume
                   3'b000: begin OLED_data = oled_welcome; end
                   3'b001: begin OLED_data = oled_menu; end
                   3'b010: begin OLED_data = oled_bars; end
                   3'b011: begin OLED_data = oled_flag; end                                           
                   3'b100: begin OLED_data = oled_vertical; end                        
                   3'b101: begin OLED_data = oled_circle; end          
                   endcase
                   end
                   
       always @(posedge my_20KHz_clk)
               begin      
                       MODE <= 3'b000;  
                       if(sw[4] == 1) begin MODE <= 3'b001; 
                            if(sw[12] == 1)begin MODE <= 3'b010; end
                            
                            else if(sw[13] == 1)begin
                            MODE <= 3'b011; end
                            else if(sw[14] == 1)begin
                             MODE <= 3'b100; end
                             else if(sw[15] == 1)begin
                              MODE <= 3'b101; end
                              end
                end
                                             
      /*                 if (buttonR)
                       begin
                           if(MODE == 3'b100) begin
                               MODE <= 3'b000;
                           end
                           else if (MODE == 3'b101) begin
                               MODE <= 3'b000;
                           end
                           else begin
                               MODE <= (MODE == 3'b011) ? 3'b000 : MODE + 1;
                           end
                       end 
                       else if (buttonL) begin
                           if(MODE == 3'b100) begin
                               MODE <= 3'b011;
                           end
                           else if (MODE == 3'b101) begin
                               MODE <= 3'b011;
                           end
                           else begin 
                               MODE <= (MODE == 3'b000) ? 3'b011 : MODE - 1;
                           end
                       end
                       else if (buttonC) begin
                           MODE <= 3'b100;
                       end
                       
                       else if (buttonD) begin
                           if(MODE == 3'b100) begin
                               MODE <= 3'b101;
                           end
                           else begin
                               MODE <= (MODE == 3'b101)? 3'b100 : 3'b100;
                           end
                       end
                       else if (buttonU) begin
                           if(MODE == 3'b100) begin
                               MODE <= 3'b101;
                           end
                           else begin
                               MODE <= (MODE == 3'b101)? 3'b100 : 3'b100;
                           end
                       end*/
              

endmodule