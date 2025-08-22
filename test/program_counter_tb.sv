`define RESET_VECTOR 32'h00001000
`timescale 1ns / 1ps
module program_counter_tb();
  
  logic clk;
  logic reset;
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

  initial clk = 1'b0;
  always #1 clk = ~clk;

  // check that there is no write if we = 0
  initial begin
    $display("Starting Program Counter Test...");

    // Initialize inputs
    jump_target = 32'b0;
    reset = 1;
    jump = 0;

    // ---- Test 1: resets to RESET_VECTOR ----
    @(negedge clk);
    assert (pc == `RESET_VECTOR)
      else $display("FAIL: program counter does not reset");
    @(negedge clk);
    reset = 0;
    $display("pc test 1 finished");

    // ---- Test 2: Test default increment ----
    @(negedge clk);
    assert (pc == `RESET_VECTOR + 32'd4)
      else $display("FAIL: program counter did not increment");

    $display("pc test 2 finished");
    // ---- Test 3: Test jump when jump high ----
    @(negedge clk);
    jump_target = 32'h12345678;
    jump = 1;
    @(negedge clk);
    assert (pc == 32'h12345678) // could be X or old value
      else $display("FAIL: program counter failed to jump");

    $display("pc test 3 finished");
    // ---- Test 4: Test reset overrides jump ----
    @(negedge clk);
    reset = 1;
    @(negedge clk);
    assert (pc == `RESET_VECTOR)
      else $display("FAIL: program counter failed to reset");

    $display("pc test 4 finished");
    // ---- Test 5: Test no jump when jump low ----
    @(negedge clk);
    reset = 0;
    @(negedge clk);
    //assert (pc != jump_target)
    //  else $display("FAIL: program counter jumped when shouldn't have");

    $display("pc test 5 finished");
    $display("Program counter tests finished.");
    $finish;
  end
    
endmodule : program_counter_tb

