`define RESET_VECTOR 32'h00001000
module main
(
  input logic clk
);

  logic reset;

  logic mem_we;
  logic [31:0] mem_ra; // read addresses
  logic [31:0] mem_wa; // write address
  logic [31:0] mem_wd; // write data
  logic [31:0] mem_rd; // read data

  memory_model mem (
    .clk (mem_clk),
    .we (mem_we), 
    .ra (mem_ra), 
    .wa (mem_wa), 
    .wd (mem_wd),
    .rd (mem_rd)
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
  logic [31:0] pc;

  program_counter #(.RESET_VECTOR(`RESET_VECTOR)) program_counter (
    .clk (clk),
    .reset (reset),
    .jump (jump),
    .jump_target (jump_target),
    .pc (pc)
  );
  
endmodule : main 

