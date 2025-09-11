`ifndef RISCV32I_DEF_SVH
`define RISCV32I_DEF_SVH

`define RESET_VECTOR 32'h00000000

// Opcodes
`define OPCODE_RTYPE 7'b0110011
`define OPCODE_ITYPE 7'b0010011
`define OPCODE_LOAD  7'b0000011
`define OPCODE_STORE 7'b0100011
`define OPCODE_BRANCH 7'b1100011
`define OPCODE_JAL 7'b1101111
`define OPCODE_JALR 7'b1100111
`define OPCODE_LUI 7'b0110111
`define OPCODE_AUIPC 7'b0010111
`define OPCODE_FENCE 7'b0001111
`define OPCODE_ECALLBREAK 7'b1110011

// R-type ALU ops
`define RALU_ADD 4'd1
`define RALU_SUB 4'd2
`define RALU_SLL 4'd3
`define RALU_SLT 4'd4
`define RALU_SLTU 4'd5
`define RALU_XOR 4'd6
`define RALU_SRL 4'd7
`define RALU_SRA 4'd8
`define RALU_OR 4'd9
`define RALU_AND 4'd10

// I-type ALU immediate ops
`define IALU_ADDI 4'd1
`define IALU_SLTI 4'd2
`define IALU_SLTIU 4'd3
`define IALU_XORI 4'd4
`define IALU_ORI 4'd5
`define IALU_ANDI 4'd6
`define IALU_SLLI 4'd7
`define IALU_SRLI 4'd8
`define IALU_SRAI 4'd9

// Loads
`define LOAD_LB 4'd1
`define LOAD_LH 4'd2
`define LOAD_LW 4'd3
`define LOAD_LBU 4'd4
`define LOAD_LHU 4'd5

// Stores 
`define STORE_SB 4'd1
`define STORE_SH 4'd2
`define STORE_SW 4'd3

// Branches
`define BRANCH_BEQ 4'd1
`define BRANCH_BNE 4'd2
`define BRANCH_BLT 4'd3
`define BRANCH_BGE 4'd4
`define BRANCH_BLTU 4'd5
`define BRANCH_BGEU 4'd6

// Optypes
`define OPTYPE_RALU 4'd1
`define OPTYPE_IALU 4'd2
`define OPTYPE_LOAD 4'd3
`define OPTYPE_STORE 4'd4
`define OPTYPE_BRANCH 4'd5
`define OPTYPE_JAL 4'd6
`define OPTYPE_JALR 4'd7
`define OPTYPE_LUI 4'd8
`define OPTYPE_AUIPC 4'd9
`define OPTYPE_IGNORE 4'd10

typedef struct packed {
  bit [3:0] optype;
  bit [3:0] op;
  bit [31:0] pc;
  bit [31:0] rs1;
  bit [31:0] rs2;
  bit [4:0] rd;
} ex_pkg;

`endif // RISCV32I_DEF_SVH
