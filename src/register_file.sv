module register_file(
  input logic clk,
  input logic we, // write-enable
  input logic [4:0] ra1, ra2, // read addresses
  input logic [4:0] wa, // write address
  input logic [31:0] wd, // write data
  output logic [31:0] rd1, rd2 // read data
);

  // risc-v specifies 32 general purpose registers x0-x31
  //  with x0 hard-wired to zero.
  logic [31:0] regs [31:1];

  assign rd1 = (ra1 == 0) ? 32'b0 : regs[ra1];
  assign rd2 = (ra2 == 0) ? 32'b0 : regs[ra2];

  always_ff @(posedge clk) begin
    if (we && wa != 0) begin
      regs[wa] <= wd;
    end
  end


endmodule : register_file
