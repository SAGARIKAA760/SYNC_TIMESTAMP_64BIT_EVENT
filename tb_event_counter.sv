`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:47:37
// Design Name: 
// Module Name: tb_event_counter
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



module tb_event_counter;

logic clk;
logic reset;
logic sync_pulse;

logic [31:0] timestamp_counter;
logic [31:0] sync_number;
logic [63:0] event_data;
logic event_valid;

event_counter uut (
    .clk(clk),
    .reset(reset),
    .sync_pulse(sync_pulse),
    .timestamp_counter(timestamp_counter),
    .sync_number(sync_number),
    .event_data(event_data),
    .event_valid(event_valid)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    reset = 1;
    sync_pulse = 0;

    #20;
    reset = 0;

    #100;
    sync_pulse = 1;

    #10;
    sync_pulse = 0;

    #100;
    sync_pulse = 1;

    #10;
    sync_pulse = 0;

    #100;
    $finish;
end

always @(posedge clk) begin
    #1;
    if (event_valid) begin
        $display("Sync Number = %0d", event_data[63:32]);
        $display("Timestamp   = %0d", event_data[31:0]);
        $display("Event Data  = %016h", event_data);
        $display("---------------------------");
    end
end

endmodule

