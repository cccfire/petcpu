module program_counter #(
  parameter RESET_VECTOR = 32'h00001000 
)(
  input logic clk,
  input logic reset,
  input logic jump,
  input logic [31:0] jump_target,
  output logic [31:0] pc
);
  
  always_ff @(posedge clk) begin
    if (reset) begin
      pc <= RESET_VECTOR;
    end else if (jump) begin
      pc <= jump_target;
    end else begin
      pc <= pc + 32'd4;
    end
  end

endmodule : program_counter
