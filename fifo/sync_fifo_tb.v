`timescale 1ns/1ps
module sync_fifo_tb;
    reg clk=0, rst_n=0, wr_en=0, rd_en=0;
    reg [7:0] din=0;
    wire [7:0] dout;
    wire full, empty;
    sync_fifo dut (.clk(clk), .rst_n(rst_n), .wr_en(wr_en), .rd_en(rd_en), .din(din), .dout(dout), .full(full), .empty(empty));
    always #5 clk = ~clk;
    integer i;
    initial begin
        #12 rst_n = 1;
        for (i=0;i<4;i=i+1) begin @(posedge clk); wr_en=1; din=i+8'hA0; end
        @(posedge clk); wr_en=0;
        for (i=0;i<4;i=i+1) begin @(posedge clk); rd_en=1; #1 $display("read %h", dout); end
        @(posedge clk); rd_en=0;
        $display("empty=%b full=%b", empty, full);
        $finish;
    end
endmodule
