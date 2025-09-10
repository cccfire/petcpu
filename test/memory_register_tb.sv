`define RESET_VECTOR 32'h00001000
`timescale 1ns / 1ps
module memory_register_tb();
  
  logic clk;
  logic reset;
  logic we;
  logic [31:0] input_value;
  logic [31:0] current_value;

  memory_register #(.RESET_VECTOR(`RESET_VECTOR)) dut (
    .clk (clk),
    .reset (reset),
    .we (we),
    .input_value (input_value),
    .current_value (current_value)
  );

  initial clk = 1'b0;
  always #1 clk = ~clk;

  // check that there is no write if we = 0
  initial begin
    $display("Starting memory address register Test...");

    // Initialize inputs
    input_value = 32'b0;
    reset = 1;
    we = 0;

    // ---- Test 1: resets to RESET_VECTOR ----
    @(negedge clk);
    assert (current_value == `RESET_VECTOR)
      else $display("FAIL: memory address register does not reset");
    @(negedge clk);
    reset = 0;

    // ---- Test 2: Test we when we high ----
    @(negedge clk);
    input_value = 32'h12345678;
    we = 1;
    @(negedge clk);
    assert (current_value == 32'h12345678) // could be X or old value
      else $display("FAIL: memory address register failed to we");

    // ---- Test 3: Test reset overrides we ----
    @(negedge clk);
    reset = 1;
    @(negedge clk);
    assert (current_value == `RESET_VECTOR)
      else $display("FAIL: memory address register failed to reset");

    // ---- Test 4: Test no we when we low ----
    @(negedge clk);
    input_value = 32'h0;
    reset = 0;
    we = 0;
    @(negedge clk);
    assert (current_value != input_value)
      else $display("FAIL: memory address register weed when shouldn't have");

    $display("memory address register tests finished.");
    $finish;
  end
    
endmodule : memory_register_tb


