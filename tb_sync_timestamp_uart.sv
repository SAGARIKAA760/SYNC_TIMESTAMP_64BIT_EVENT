`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 20:59:18
// Design Name: 
// Module Name: tb_sync_timestamp_uart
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



module tb_sync_timestamp_uart;

logic clk;
logic reset;
logic sync_pulse;

wire uart_tx_out;

wire [31:0] timestamp_counter;
wire [31:0] sync_number;
wire [63:0] event_data;
wire event_valid;
wire [4:0] fifo_count;

localparam integer BIT_PERIOD = 8680;

sync_timestamp_uart_top uut (
    .clk(clk),
    .reset(reset),
    .sync_pulse(sync_pulse),
    .uart_tx_out(uart_tx_out),
    .timestamp_counter(timestamp_counter),
    .sync_number(sync_number),
    .event_data(event_data),
    .event_valid(event_valid),
    .fifo_count(fifo_count)
);

initial clk = 0;
always #5 clk = ~clk;

task automatic receive_byte;
    integer i;
    reg [7:0] rx_byte;
    begin
        @(negedge uart_tx_out);

        #(BIT_PERIOD/2);

        if (uart_tx_out !== 1'b0)
            $display("ERROR: Invalid start bit");

        for (i = 0; i < 8; i = i + 1) begin
            #BIT_PERIOD;
            rx_byte[i] = uart_tx_out;
        end

        #BIT_PERIOD;

        $display("Received Byte = %02h", rx_byte);
    end
endtask

initial begin
    reset = 1;
    sync_pulse = 0;

    #100;
    reset = 0;

    repeat (20) @(posedge clk);
    sync_pulse = 1;

    @(posedge clk);
    sync_pulse = 0;

    repeat (20) @(posedge clk);
    sync_pulse = 1;

    @(posedge clk);
    sync_pulse = 0;
end

initial begin
    wait (reset == 0);

    repeat (2) begin
        repeat (9) receive_byte();
    end

    $display("UART BYTE RECEPTION COMPLETED");
    #100;
    $finish;
end

endmodule

