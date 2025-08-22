`timescale 1ns / 1ps
module register_file_tb();
  
  logic clk;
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

  initial clk = 1'b0;
  always #1 clk = ~clk;

  // check that there is no write if we = 0
  initial begin
    $display("Starting Register File Test...");

    // Initialize inputs
    we = 0; wa = 0; wd = 0;
    ra1 = 0; ra2 = 0;

    // ---- Test 1: x0 is always zero ----
    #1;
    ra1 = 0;
    #1;
    assert (rd1 == 32'd0)
      else $display("FAIL: x0 did not return 0");

    // ---- Test 2: Write and read back ----
    @(negedge clk);
    wa = 5'd5; wd = 32'hDEADBEEF; we = 1;
    @(negedge clk);
    we = 0;
    ra1 = 5'd5;
    #1;
    assert (rd1 == 32'hDEADBEEF)
      else $display("FAIL: Register 5 did not store value");

    // ---- Test 3: Writes disabled ----
    @(negedge clk);
    wa = 5'd6; wd = 32'h12345678; we = 0; // no write
    ra1 = 5'd6;
    #1;
    assert (rd1 !== 32'h12345678) // could be X or old value
      else $display("FAIL: Register 6 changed without write enable");

    // ---- Test 4: Writes to x0 ignored ----
    @(negedge clk);
    wa = 5'd0; wd = 32'hCAFEBABE; we = 1;
    @(negedge clk);
    we = 0;
    ra1 = 5'd0;
    #1;
    assert (rd1 == 32'd0)
      else $display("FAIL: Write to x0 was not ignored");

    // ---- Test 5: Dual read ----
    @(negedge clk);
    wa = 5'd7; wd = 32'hAAAAAAAA; we = 1;
    @(negedge clk);
    we = 0;
    ra1 = 5'd5;  // should be DEADBEEF
    ra2 = 5'd7;  // should be AAAAAAAA
    #1;
    assert (rd1 == 32'hDEADBEEF && rd2 == 32'hAAAAAAAA)
      else $display("FAIL: Dual read mismatch");

    $display("Register file tests finished.");
    $finish;
  end
    
endmodule : register_file_tb
