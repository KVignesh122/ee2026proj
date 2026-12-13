`timescale 1ns / 1ps

module Timer(
    input CLOCK,
    output reg out = 0,
    input [31:0] temp
    );

    reg [31:0] count = 0;

    always @(posedge CLOCK)
    begin
        count <= (count == temp) ? 0 : count + 1;
        out <= (count == 0) ? ~out : out;
    end

endmodule
