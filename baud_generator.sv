`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:51:44
// Design Name: 
// Module Name: baud_generator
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



module baud_generator (
    input  logic clk,
    input  logic reset,
    output logic baud_tick
);

localparam integer CLOCK_FREQ = 100_000_000;
localparam integer BAUD_RATE  = 115200;
localparam integer DIVISOR    = CLOCK_FREQ / BAUD_RATE;

logic [9:0] count;

always_ff @(posedge clk) begin
    if (reset) begin
        count     <= 0;
        baud_tick <= 0;
    end
    else begin
        if (count == DIVISOR - 1) begin
            count     <= 0;
            baud_tick <= 1;
        end
        else begin
            count     <= count + 1'b1;
            baud_tick <= 0;
        end
    end
end

endmodule

