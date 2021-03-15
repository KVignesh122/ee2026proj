`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
//
//  FILL IN THE FOLLOWING INFORMATION:
//
//  LAB SESSION DAY (Delete where applicable): MONDAY P.M, TUESDAY P.M, WEDNESDAY P.M, THURSDAY A.M., THURSDAY P.M
//
//  STUDENT A NAME: 
//  STUDENT A MATRICULATION NUMBER: 
//
//  STUDENT B NAME: 
//  STUDENT B MATRICULATION NUMBER: 
//
//////////////////////////////////////////////////////////////////////////////////


module Top_Student (
    input  J_MIC3_Pin3,   // Connect from this signal to Audio_Capture.v
    input clock,
    input sw,
    output J_MIC3_Pin1,   // Connect to this signal from Audio_Capture.v
    output J_MIC3_Pin4,    // Connect to this signal from Audio_Capture.v
    output [11:0] led
    );

    wire [11:0] mic_in;
    wire clk20kHz;
    
    clk20k clk1(clock, clk20kHz);

    Audio_Capture capture(clock, clk20kHz, J_MIC3_Pin3, J_MIC3_Pin1, J_MIC3_Pin4, mic_in);
//    ledDisplay display(mic_in, sw, led);

    assign led = (sw == 1) ? mic_in : 12'b0;
      
endmodule
