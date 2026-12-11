`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:53:13
// Design Name: 
// Module Name: uart_tx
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



module uart_tx (
    input  logic       clk,
    input  logic       reset,
    input  logic       baud_tick,
    input  logic       tx_start,
    input  logic [7:0] tx_data,

    output logic       tx,
    output logic       tx_busy,
    output logic       tx_done
);

logic [7:0] shift_reg;
logic [3:0] bit_count;
logic [1:0] state;

localparam IDLE  = 2'd0;
localparam START = 2'd1;
localparam DATA  = 2'd2;
localparam STOP  = 2'd3;

always_ff @(posedge clk) begin
    if (reset) begin
        state     <= IDLE;
        tx        <= 1'b1;
        tx_busy   <= 1'b0;
        tx_done   <= 1'b0;
        shift_reg <= 8'd0;
        bit_count <= 0;
    end
    else begin
        tx_done <= 1'b0;

        case (state)

            IDLE: begin
                tx <= 1'b1;
                tx_busy <= 1'b0;

                if (tx_start) begin
                    shift_reg <= tx_data;
                    tx_busy <= 1'b1;
                    state <= START;
                end
            end

            START: begin
                if (baud_tick) begin
                    tx <= 1'b0;
                    state <= DATA;
                    bit_count <= 0;
                end
            end

            DATA: begin
                if (baud_tick) begin
                    tx <= shift_reg[0];
                    shift_reg <= {1'b0, shift_reg[7:1]};

                    if (bit_count == 7)
                        state <= STOP;

                    bit_count <= bit_count + 1'b1;
                end
            end

            STOP: begin
                if (baud_tick) begin
                    tx <= 1'b1;
                    tx_done <= 1'b1;
                    tx_busy <= 1'b0;
                    state <= IDLE;
                end
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule

