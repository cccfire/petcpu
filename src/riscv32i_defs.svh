`ifndef RISCV32I_DEF_SVH
`define RISCV32I_DEF_SVH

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

// R-type ALU ops
typedef enum bit [3:0] {
  ADD, SUB, SLL, SLT, SLTU, XOR, SRL, SRA, OR, AND
} r_alu_op;

// I-type ALU immediate ops
typedef enum bit [3:0] {
  ADDI, SLTI, SLTIU, XORI, ORI, ANDI, SLLI, SRLI, SRAI
} i_alu_op;

// Loads
typedef enum bit [3:0] {
  LB, LH, LW, LBU, LHU
} load_op;

// Stores 
typedef enum bit [3:0] {
  SB, SH, SW
} store_op;

// Branches
typedef enum bit [3:0] {
  BEQ, BNE, BLT, BGE, BLTU, BGEU
} branch_op;


typedef enum bit [3:0] {
  RALU, IALU, LOAD, STORE, BRANCH, JAL, JALR, LUI, AUIPC
} optype;

typedef struct packed {
  optype optype_sel;
  bit [3:0] op;
  bit [31:0] pc;
  bit [31:0] arg1;
  bit [31:0] arg2;
  bit [31:0] rs;
} ex_pkg;

`endif // RISCV32I_DEF_SVH
