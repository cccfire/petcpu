`define RESET_VECTOR 32'h00001000
module main
(
  input logic clk
);

  logic reset;

  // instantiate register file
  
  logic we;
  logic [4:0] ra1, ra2; // read addresses
  logic [4:0] wa; // write address
  logic [31:0] wd; // write data
  logic [31:0] rd1, rd2; // read data

  register_file dut (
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

  program_counter #(.RESET_VECTOR(`RESET_VECTOR)) dut (
    .clk (clk),
    .reset (reset),
    .jump (jump),
    .jump_target (jump_target),
    .pc (pc)
  );
  
endmodule : main 

