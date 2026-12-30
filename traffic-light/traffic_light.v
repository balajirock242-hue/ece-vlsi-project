// Traffic Light Controller - FPGA / Verilog
// Balaji M - ECE Project
// 4-way junction: North-South and East-West
// States: NS Green -> NS Yellow -> EW Green -> EW Yellow -> repeat
// Emergency input: all red

module traffic_light #(
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3
)(
    input  wire clk,
    input  wire rst_n,
    input  wire emergency,
    output reg  ns_red, ns_yellow, ns_green,
    output reg  ew_red, ew_yellow, ew_green
);
    localparam S_NS_GREEN  = 2'd0;
    localparam S_NS_YELLOW = 2'd1;
    localparam S_EW_GREEN  = 2'd2;
    localparam S_EW_YELLOW = 2'd3;

    reg [1:0] state, next_state;
    reg [31:0] counter;

    wire time_done = (state == S_NS_GREEN  && counter >= GREEN_TIME-1)  ||
                     (state == S_EW_GREEN  && counter >= GREEN_TIME-1)  ||
                     (state == S_NS_YELLOW && counter >= YELLOW_TIME-1) ||
                     (state == S_EW_YELLOW && counter >= YELLOW_TIME-1);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_NS_GREEN;
            counter <= 0;
        end else if (emergency) begin
            counter <= 0;
        end else if (time_done) begin
            state <= next_state;
            counter <= 0;
        end else begin
            counter <= counter + 1;
        end
    end

    always @(*) begin
        case (state)
            S_NS_GREEN:  next_state = S_NS_YELLOW;
            S_NS_YELLOW: next_state = S_EW_GREEN;
            S_EW_GREEN:  next_state = S_EW_YELLOW;
            default:     next_state = S_NS_GREEN;
        endcase
    end

    always @(*) begin
        ns_red=0; ns_yellow=0; ns_green=0;
        ew_red=0; ew_yellow=0; ew_green=0;
        if (emergency) begin
            ns_red = 1; ew_red = 1;
        end else begin
            case (state)
                S_NS_GREEN:  begin ns_green=1;  ew_red=1;    end
                S_NS_YELLOW: begin ns_yellow=1; ew_red=1;    end
                S_EW_GREEN:  begin ew_green=1;  ns_red=1;    end
                S_EW_YELLOW: begin ew_yellow=1; ns_red=1;    end
            endcase
        end
    end
endmodule
