`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:54:34
// Design Name: 
// Module Name: fifo_uart_controller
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



module fifo_uart_controller (
    input  logic        clk,
    input  logic        reset,

    input  logic [63:0] fifo_dout,
    input  logic        fifo_empty,
    output logic        fifo_rd_en,

    input  logic        baud_tick,
    output logic        tx,
    output logic        tx_busy
);

logic [63:0] event_reg;
logic [7:0] tx_data;
logic tx_start;
logic tx_done;

logic [3:0] byte_count;
logic [2:0] state;

localparam IDLE       = 3'd0;
localparam START_BYTE = 3'd1;
localparam WAIT_START = 3'd2;
localparam SEND_DATA  = 3'd3;
localparam WAIT_DATA  = 3'd4;

assign fifo_rd_en = (state == IDLE) && !fifo_empty;

uart_tx uart_inst (
    .clk(clk),
    .reset(reset),
    .baud_tick(baud_tick),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx(tx),
    .tx_busy(tx_busy),
    .tx_done(tx_done)
);

always_ff @(posedge clk) begin
    if (reset) begin
        state      <= IDLE;
        event_reg  <= 64'd0;
        tx_data    <= 8'd0;
        tx_start   <= 1'b0;
        byte_count <= 0;
    end
    else begin
        tx_start <= 1'b0;

        case (state)

            IDLE: begin
                if (!fifo_empty) begin
                    event_reg <= fifo_dout;
                    byte_count <= 0;
                    state <= START_BYTE;
                end
            end

            START_BYTE: begin
                tx_data <= 8'hAA;
                tx_start <= 1'b1;
                state <= WAIT_START;
            end

            WAIT_START: begin
                if (tx_done) begin
                    tx_data <= event_reg[63:56];
                    tx_start <= 1'b1;
                    byte_count <= 1;
                    state <= WAIT_DATA;
                end
            end

            WAIT_DATA: begin
                if (tx_done) begin
                    if (byte_count == 8) begin
                        state <= IDLE;
                    end
                    else begin
                        case (byte_count)
                            1: tx_data <= event_reg[55:48];
                            2: tx_data <= event_reg[47:40];
                            3: tx_data <= event_reg[39:32];
                            4: tx_data <= event_reg[31:24];
                            5: tx_data <= event_reg[23:16];
                            6: tx_data <= event_reg[15:8];
                            7: tx_data <= event_reg[7:0];
                            default: tx_data <= 8'h00;
                        endcase

                        byte_count <= byte_count + 1'b1;
                        tx_start <= 1'b1;
                    end
                end
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule
