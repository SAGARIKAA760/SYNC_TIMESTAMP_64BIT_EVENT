`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 21:32:17
// Design Name: 
// Module Name: sync_timestamp_uart_board_top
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



module sync_timestamp_uart_board_top (
    input  logic CLK100MHZ,
    input  logic reset,
    input  logic sync_pulse,
    output logic uart_tx_out
);

logic [31:0] timestamp_counter;
logic [31:0] sync_number;
logic [63:0] event_data;
logic event_valid;
logic [4:0] fifo_count;

sync_timestamp_uart_top uut (
    .clk(CLK100MHZ),
    .reset(reset),
    .sync_pulse(sync_pulse),
    .uart_tx_out(uart_tx_out),
    .timestamp_counter(timestamp_counter),
    .sync_number(sync_number),
    .event_data(event_data),
    .event_valid(event_valid),
    .fifo_count(fifo_count)
);

endmodule

