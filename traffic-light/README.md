# Traffic Light Controller using FPGA (Verilog)

By Balaji M, ECE

## Aim
Design a 4-way traffic light controller using FSM in Verilog, implementable on FPGA.

## Working
States repeat:
1. North-South Green, East-West Red
2. North-South Yellow, East-West Red
3. East-West Green, North-South Red
4. East-West Yellow, North-South Red

Emergency input makes all lights Red.

## Files
- `traffic_light.v` - main design, FSM + counter
- `traffic_light_tb.v` - testbench

## Run simulation
```bash
iverilog -o traffic_light_tb traffic_light.v traffic_light_tb.v
vvp traffic_light_tb
gtkwave traffic_light.vcd
```

## Viva points
- FSM has 4 states, 2-bit state register.
- Counter controls green/yellow timing.
- Parameters GREEN_TIME and YELLOW_TIME change timing easily.
- Emergency is a safety feature.
- Same design can drive LEDs on FPGA board; clock divider needed for real seconds.

## Future scope
Pedestrian button, sensor-based timing, countdown display, ambulance priority.
