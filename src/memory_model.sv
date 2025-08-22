module memory_model
#(
  parameter SIZE = 100
)(
  input logic clk,
  input logic we, // write-enable
  input logic [31:0] ra, // read address
  input logic [31:0] wa, // write address
  input logic [31:0] wd, // write data
  output logic [31:0] rd // read data
);

  logic [31:0][0:SIZE-1] mem;

  assign rd = (ra <= SIZE) ? mem[ra[31:2]] : 32'b0;

  always_ff @(posedge clk) begin
    if (we && wa[31:2] <= SIZE) begin
      mem[wa[31:2]] <= wd;
    end
  end

endmodule : memory_model
