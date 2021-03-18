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
//  STUDENT B NAME: Kishor Kumar
//  STUDENT B MATRICULATION NUMBER: A0218445A
//
//////////////////////////////////////////////////////////////////////////////////


module Top_Student (
    input CLOCK,
    output J_MIC3_Pin1,   // Connect to this signal from Audio_Capture.v
    input  J_MIC3_Pin3,   // Connect from this signal to Audio_Capture.v
    output J_MIC3_Pin4,    // Connect to this signal from Audio_Capture.v
    output [11:0] led,
    input sw,
    input btnC,
    output [7:0] JC
    );

      wire [15:0] oled_data;
      wire teststate; 
      wire pb_out;
      wire frame_begin;
      wire sample_pixel;
      wire sending_pixels;
      wire [12:0]pixel_index;
      wire cs;
      wire sdin;
      wire sclk;
      wire d_cn;
      wire [15:0]pixel_data;
      wire resn;
      wire vccen;
      wire pmoden;
      wire clk20khz;
      wire reset;
      wire clk6p25m;
      wire [11:0] MIC_in;

    //assign oled_data[10:5] = 16'h07E0;
    assign oled_data[10:5] = MIC_in[11:6];      
    assign JC[0] = cs;
    assign JC[1] = sdin;
    assign JC[3] = sclk;
    assign JC[2] = 0;
    assign JC[4] = d_cn;
    assign JC[5] = resn;
    assign JC[6] = vccen;
    assign JC[7] = pmoden;
    
    Timer a(CLOCK, clk20khz, 32'd2499);
    Timer b(CLOCK, clk6p25m, 32'd7);
    Debounce pulse(clk6p25m, btnC, reset);
    
    Oled_Display test (
                    clk6p25m,
                    reset,
                    frame_begin, 
                    sending_pixels,
                    sample_pixel, 
                    pixel_index, 
                    oled_data, 
                    JC[0], 
                    JC[1], 
                    JC[3], 
                    JC[4], 
                    JC[5], 
                    JC[6],
                    JC[7],
                    teststate
                    );
                    
    Audio_Capture microphone(
                        CLOCK,                  // 100MHz clock
                        clk20khz,                   // sampling clock, 20kHz
                        J_MIC3_Pin3,                 // J_MIC3_Pin3, serial mic input
                        J_MIC3_Pin1,            // J_MIC3_Pin1
                        J_MIC3_Pin4,            // J_MIC3_Pin4, MIC3 serial clock
                        MIC_in     // 12-bit audio sample data
                        );
    
    assign led = (sw) ? MIC_in : 0;
    
endmodule