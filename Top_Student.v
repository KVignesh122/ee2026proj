`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
//
//  FILL IN THE FOLLOWING INFORMATION:
//
//  LAB SESSION DAY (Delete where applicable): THURSDAY A.M
//
//  STUDENT A NAME: Vignesh Kumaravel
//  STUDENT A MATRICULATION NUMBER: 
//
//  STUDENT B NAME: Kishor Kumar
//  STUDENT B MATRICULATION NUMBER: A0218445A 
//
//////////////////////////////////////////////////////////////////////////////////


module Top_Student (
//    input  J_MIC3_Pin3,   // Connect from this signal to Audio_Capture.v
//    output J_MIC3_Pin1,   // Connect to this signal from Audio_Capture.v
//    output J_MIC3_Pin4,    // Connect to this signal from Audio_Capture.v
    input CLOCK, 
    input btnC,
    output [7:0]JB
);

  reg [16:0] oled_data = 16'h07E0;
  wire teststate; 
  wire clk;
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
  
  assign JB[0] = cs;
  assign JB[1] = sdin;
  assign JB[3] = sclk;
  assign JB[2] = 0;
  assign JB[4] = d_cn;
  assign JB[5] = resn;
  assign JB[6] = vccen;
  assign JB[7] = pmoden;
  
  clk6p25m dut1(CLOCK,clk);
  debounce dut2(btnC, CLOCK, pb_out);
  Oled_Display dut(clk, pb_out, frame_begin, sending_pixels, sample_pixel, pixel_index, oled_data, cs, sdin, sclk, d_cn, resn, vccen, pmoden,teststate);

endmodule