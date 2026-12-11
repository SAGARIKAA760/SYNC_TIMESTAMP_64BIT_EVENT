`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:55:46
// Design Name: 
// Module Name: sync_timestamp_uart_top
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



module sync_timestamp_uart_top (
    input  logic        clk,
    input  logic        reset,
    input  logic        sync_pulse,

    output logic        uart_tx_out,

    output logic [31:0] timestamp_counter,
    output logic [31:0] sync_number,
    output logic [63:0] event_data,
    output logic        event_valid,
    output logic [4:0]  fifo_count
);

logic [63:0] fifo_dout;
logic fifo_full;
logic fifo_empty;
logic fifo_rd_en;

logic baud_tick;
logic tx_busy;

event_counter counter_inst (
    .clk(clk),
    .reset(reset),
    .sync_pulse(sync_pulse),
    .timestamp_counter(timestamp_counter),
    .sync_number(sync_number),
    .event_data(event_data),
    .event_valid(event_valid)
);

event_fifo fifo_inst (
    .clk(clk),
    .reset(reset),
    .wr_en(event_valid),
    .rd_en(fifo_rd_en),
    .din(event_data),
    .dout(fifo_dout),
    .full(fifo_full),
    .empty(fifo_empty),
    .count(fifo_count)
);

baud_generator baud_inst (
    .clk(clk),
    .reset(reset),
    .baud_tick(baud_tick)
);

fifo_uart_controller controller_inst (
    .clk(clk),
    .reset(reset),
    .fifo_dout(fifo_dout),
    .fifo_empty(fifo_empty),
    .fifo_rd_en(fifo_rd_en),
    .baud_tick(baud_tick),
    .tx(uart_tx_out),
    .tx_busy(tx_busy)
);

endmodule

