// Single-Cycle RISC-V CPU (RV32I subset) - Balaji M ECE Project
// Supports: ADD SUB AND OR XOR ADDI LW SW BEQ JAL
module riscv_cpu(input wire clk, input wire rst_n, output wire [31:0] pc_out, output wire [31:0] instr_out);
    reg [31:0] pc;
    reg [31:0] regs [0:31];
    reg [31:0] imem [0:63];
    reg [31:0] dmem [0:63];
    integer i;

    wire [31:0] instr = imem[pc[7:2]];
    assign pc_out = pc;
    assign instr_out = instr;

    wire [6:0] opcode = instr[6:0];
    wire [4:0] rd = instr[11:7];
    wire [2:0] funct3 = instr[14:12];
    wire [4:0] rs1 = instr[19:15];
    wire [4:0] rs2 = instr[24:20];
    wire [6:0] funct7 = instr[31:25];

    wire [31:0] imm_i = {{20{instr[31]}}, instr[31:20]};
    wire [31:0] imm_s = {{20{instr[31]}}, instr[31:25], instr[11:7]};
    wire [31:0] imm_b = {{19{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8], 1'b0};
    wire [31:0] imm_j = {{11{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};

    wire [31:0] a = (rs1==0)?32'b0:regs[rs1];
    wire [31:0] b = (rs2==0)?32'b0:regs[rs2];

    reg [31:0] alu_result;
    always @(*) begin
        case (opcode)
            7'b0110011: begin // R-type
                case ({funct7,funct3})
                    {7'b0000000,3'b000}: alu_result = a + b; // ADD
                    {7'b0100000,3'b000}: alu_result = a - b; // SUB
                    {7'b0000000,3'b111}: alu_result = a & b; // AND
                    {7'b0000000,3'b110}: alu_result = a | b; // OR
                    {7'b0000000,3'b100}: alu_result = a ^ b; // XOR
                    default: alu_result = a + b;
                endcase
            end
            7'b0010011: alu_result = a + imm_i; // ADDI
            7'b0000011: alu_result = a + imm_i; // LW addr
            7'b0100011: alu_result = a + imm_s; // SW addr
            default: alu_result = a + b;
        endcase
    end

    wire is_load  = (opcode==7'b0000011);
    wire is_store = (opcode==7'b0100011);
    wire is_branch= (opcode==7'b1100011);
    wire is_jal   = (opcode==7'b1101111);
    wire reg_write= (opcode==7'b0110011)||(opcode==7'b0010011)||is_load||is_jal;
    wire [31:0] write_data = is_load ? dmem[alu_result[7:2]] : is_jal ? pc+4 : alu_result;
    wire branch_taken = is_branch && (a==b); // BEQ

    initial begin
        for(i=0;i<64;i=i+1) begin imem[i]=32'h00000013; dmem[i]=0; end
        // Program: x1=5, x2=7, x3=x1+x2=12, x4=x3-x1=7, store x3 to mem[0], load x5=mem[0]
        imem[0]=32'h00500093; // addi x1,x0,5
        imem[1]=32'h00700113; // addi x2,x0,7
        imem[2]=32'h002081b3; // add x3,x1,x2
        imem[3]=32'h40118233; // sub x4,x3,x1
        imem[4]=32'h00302023; // sw x3,0(x0)
        imem[5]=32'h00002283; // lw x5,0(x0)
        imem[6]=32'h0000006f; // jal x0,0 (halt loop)
    end

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            pc <= 0;
            for(i=0;i<32;i=i+1) regs[i]<=0;
        end else begin
            if(reg_write && rd!=0) regs[rd] <= write_data;
            if(is_store) dmem[alu_result[7:2]] <= b;
            if(is_jal) pc <= pc + imm_j;
            else if(branch_taken) pc <= pc + imm_b;
            else pc <= pc + 4;
            regs[0] <= 0;
        end
    end
endmodule
