// UART Transmitter, 8N1
module uart_tx #(
    parameter CLK_FREQ = 50000000,
    parameter BAUD = 9600
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       tx_start,
    input  wire [7:0] tx_data,
    output reg        tx,
    output reg        tx_busy
);
    localparam DIV = CLK_FREQ / BAUD;
    reg [15:0] baud_cnt;
    reg [3:0] bit_cnt;
    reg [9:0] shift;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx <= 1'b1; tx_busy <= 1'b0; baud_cnt <= 0; bit_cnt <= 0; shift <= 10'h3FF;
        end else if (!tx_busy && tx_start) begin
            shift <= {1'b1, tx_data, 1'b0}; // stop, data, start
            tx_busy <= 1'b1; baud_cnt <= 0; bit_cnt <= 0;
        end else if (tx_busy) begin
            if (baud_cnt == DIV-1) begin
                baud_cnt <= 0;
                tx <= shift[0];
                shift <= {1'b1, shift[9:1]};
                bit_cnt <= bit_cnt + 1;
                if (bit_cnt == 9) tx_busy <= 1'b0;
            end else begin
                baud_cnt <= baud_cnt + 1;
            end
        end
    end
endmodule
