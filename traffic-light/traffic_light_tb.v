`timescale 1ns/1ps
module traffic_light_tb;
    reg clk=0, rst_n=0, emergency=0;
    wire ns_red, ns_yellow, ns_green, ew_red, ew_yellow, ew_green;

    traffic_light #(.GREEN_TIME(5), .YELLOW_TIME(2)) dut (
        .clk(clk), .rst_n(rst_n), .emergency(emergency),
        .ns_red(ns_red), .ns_yellow(ns_yellow), .ns_green(ns_green),
        .ew_red(ew_red), .ew_yellow(ew_yellow), .ew_green(ew_green)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);
        $monitor("%0t NS RYG=%b%b%b EW RYG=%b%b%b emerg=%b",
                 $time, ns_red, ns_yellow, ns_green, ew_red, ew_yellow, ew_green, emergency);
        #12 rst_n = 1;
        #200 emergency = 1;
        #30 emergency = 0;
        #200 $finish;
    end
endmodule
