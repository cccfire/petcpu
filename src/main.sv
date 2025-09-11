`include "src/riscv32i_defs.svh"
`define RESET_VECTOR 32'h00000000
module main
(
  input logic clk
);

  logic reset;

  // This pet cpu implements a Harvard-style memory model
  
  logic mem_we;
  logic [31:0] mem_ra; // read address
  logic [31:0] mem_wa; // write address
  logic [31:0] mem_wd; // write data
  logic [31:0] mem_rd; // read data

  memory_model mem(
    .clk (clk),
    .we (mem_we), 
    .ra (mem_ra), 
    .wa (mem_wa), 
    .wd (mem_wd),
    .rd (mem_rd)
  );

  logic instr_mem_we;
  logic [31:0] instr_mem_ra; // read address
  logic [31:0] instr_mem_wa; // write address
  logic [31:0] instr_mem_wd; // write data
  logic [31:0] instr_mem_rd; // read data

  memory_model instr_mem (
    .clk (clk),
    .we (instr_mem_we), 
    .ra (instr_mem_ra), 
    .wa (instr_mem_wa), 
    .wd (instr_mem_wd),
    .rd (instr_mem_rd)
  );

  // instantiate register file
  
  logic we;
  logic [4:0] ra1, ra2; // read addresses
  logic [4:0] wa; // write address
  logic [31:0] wd; // write data
  logic [31:0] rd1, rd2; // read data

  register_file register_file (
    .clk (clk),
    .we (we), 
    .ra1 (ra1), 
    .ra2 (ra2), 
    .wa (wa), 
    .wd (wd),
    .rd1 (rd1), 
    .rd2 (rd2)
  );

  // instantiate program counter
  
  logic jump;
  logic [31:0] jump_target;

  program_counter #(.RESET_VECTOR(`RESET_VECTOR)) program_counter (
    .clk (clk),
    .reset (reset),
    .jump (jump),
    .jump_target (jump_target),
    .pc (instr_mem_ra)
  );
  
  // instantiate current instruction register

  logic cir_we;
  logic [31:0] current_instruction;

  memory_register #(.RESET_VECTOR(`RESET_VECTOR)) cir (
    .clk (clk),
    .reset (reset),
    .we (cir_we),
    .input_value (instr_mem_rd),
    .current_value (current_instruction)
  );

  // instantiate memory address register 

  logic mar_we;
  logic [31:0] current_addr;
  logic [31:0] target_addr;

  memory_register #(.RESET_VECTOR(`RESET_VECTOR)) mar (
    .clk (clk),
    .reset (reset),
    .we (instr_we),
    .input_value (target_addr),
    .current_value (current_addr)
  );

  // instantiate memory data register 

  logic mdr_we;
  logic [31:0] current_value;

  memory_register #(.RESET_VECTOR(`RESET_VECTOR)) mdr (
    .clk (clk),
    .reset (reset),
    .we (mdr_we),
    .input_value (mem_rd),
    .current_value (current_value)
  );

  // instantiate decoder

  ex_pkg decoded;

  decoder decoder (
    .clk (clk),
    .reset (reset),
    .op (current_instruction),
    .decoded (decoded)
  );
  
endmodule : main 

