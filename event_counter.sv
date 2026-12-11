`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:46:34
// Design Name: 
// Module Name: event_counter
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



module event_counter (
    input  logic        clk,
    input  logic        reset,
    input  logic        sync_pulse,

    output logic [31:0] timestamp_counter,
    output logic [31:0] sync_number,

    output logic [63:0] event_data,
    output logic        event_valid
);

always_ff @(posedge clk) begin
    if (reset) begin
        timestamp_counter <= 32'd0;
        sync_number       <= 32'd0;
        event_data        <= 64'd0;
        event_valid       <= 1'b0;
    end
    else begin
        timestamp_counter <= timestamp_counter + 1'b1;
        event_valid <= 1'b0;

        if (sync_pulse) begin
            sync_number <= sync_number + 1'b1;

            event_data <= {
                sync_number + 1'b1,
                timestamp_counter
            };

            event_valid <= 1'b1;
        end
    end
end

endmodule

