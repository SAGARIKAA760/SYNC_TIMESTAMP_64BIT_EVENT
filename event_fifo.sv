`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:50:50
// Design Name: 
// Module Name: event_fifo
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



module event_fifo (
    input  logic        clk,
    input  logic        reset,
    input  logic        wr_en,
    input  logic        rd_en,
    input  logic [63:0] din,

    output logic [63:0] dout,
    output logic        full,
    output logic        empty,
    output logic [4:0]  count
);

logic [63:0] mem [0:15];
logic [3:0] wr_ptr;
logic [3:0] rd_ptr;

assign full  = (count == 16);
assign empty = (count == 0);
assign dout  = mem[rd_ptr];

always_ff @(posedge clk) begin
    if (reset) begin
        wr_ptr <= 0;
        rd_ptr <= 0;
        count  <= 0;
    end
    else begin
        case ({wr_en && !full, rd_en && !empty})

            2'b10: begin
                mem[wr_ptr] <= din;
                wr_ptr <= wr_ptr + 1'b1;
                count <= count + 1'b1;
            end

            2'b01: begin
                rd_ptr <= rd_ptr + 1'b1;
                count <= count - 1'b1;
            end

            2'b11: begin
                mem[wr_ptr] <= din;
                wr_ptr <= wr_ptr + 1'b1;
                rd_ptr <= rd_ptr + 1'b1;
            end

            default: begin
            end

        endcase
    end
end

endmodule
