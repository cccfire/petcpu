module memory_register #(
  parameter RESET_VECTOR = 32'h00001000 
)(
  input logic clk,
  input logic reset,
  input logic we,
  input logic [31:0] input_value,
  output logic [31:0] current_value
);
  
  always_ff @(posedge clk) begin
    if (reset) begin
      current_value <= RESET_VECTOR;
    end else if (we) begin
      current_value <= input_value;
    end
  end
endmodule : memory_register

