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
    input  J_MIC3_Pin3,   // Connect from this signal to Audio_Capture.v
    input CLOCK, 
    input btnC,
    input sw,
    output [7:0]JB,
    output J_MIC3_Pin1,   // Connect to this signal from Audio_Capture.v
    output J_MIC3_Pin4,    // Connect to this signal from Audio_Capture.v
    output [11:0] led
);

    reg [15:0] oled_data;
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
    wire [11:0] mic_in;
    wire clk20kHz;
  
  assign JB[0] = cs;
  assign JB[1] = sdin;
  assign JB[3] = sclk;
  assign JB[2] = 0;
  assign JB[4] = d_cn;
  assign JB[5] = resn;
  assign JB[6] = vccen;
  assign JB[7] = pmoden;
    
    initial begin
        oled_data = 16'h07E0;
    end
  
  clk6p25m dut1(CLOCK,clk);
    clk20k clk1(clock, clk20kHz);
    
  debounce dut2(btnC, CLOCK, pb_out);
  
    Audio_Capture capture(clock, clk20kHz, J_MIC3_Pin3, J_MIC3_Pin1, J_MIC3_Pin4, mic_in);
    assign led = (sw == 1) ? mic_in : 12'b0;
    assign oled_data = {oled_data[15:11], mic_in[11:6], oled_data[4:0]};
   // oled_data = {5'b00000, mic_in[11:6], 5'b00000};
    
    Oled_Display dut(clk, pb_out, frame_begin, sending_pixels, sample_pixel, pixel_index, oled_data, cs, sdin, sclk, d_cn, resn, vccen, pmoden,teststate);
    
    

endmodule
