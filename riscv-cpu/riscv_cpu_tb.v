`timescale 1ns/1ps
module riscv_cpu_tb;
    reg clk=0, rst_n=0;
    wire [31:0] pc, instr;
    riscv_cpu dut(.clk(clk),.rst_n(rst_n),.pc_out(pc),.instr_out(instr));
    always #5 clk=~clk;
    initial begin
        $dumpfile("riscv_cpu.vcd"); $dumpvars(0,riscv_cpu_tb);
        #12 rst_n=1;
        repeat(12) begin
            @(posedge clk); #1;
            $display("PC=%0d instr=%h x1=%0d x2=%0d x3=%0d x4=%0d x5=%0d",
                pc,instr,dut.regs[1],dut.regs[2],dut.regs[3],dut.regs[4],dut.regs[5]);
        end
        if(dut.regs[3]==12 && dut.regs[4]==7 && dut.regs[5]==12)
            $display("PASS: x3=12 x4=7 x5=12");
        else $display("FAIL");
        $finish;
    end
endmodule
