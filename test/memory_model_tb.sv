`timescale 1ns / 1ps
module memory_model_tb();
  
  logic clk;
  logic we;
  logic [31:0] ra; // read address
  logic [31:0] wa; // write address
  logic [31:0] wd; // write data
  logic [31:0] rd; // read data

  memory_model dut (
    .clk (clk),
    .we (we), 
    .ra (ra), 
    .wa (wa), 
    .wd (wd),
    .rd (rd)
  );

  initial clk = 1'b0;
  always #1 clk = ~clk;

  // check that there is no write if we = 0
  initial begin
    $display("Starting Memory Model Test...");

    // Initialize inputs
    we = 0; wa = 0; wd = 0;
    ra = 0; 

    // ---- Test 1: Write and read back ----
    @(negedge clk);
    wa = 32'd5; wd = 32'hDEADBEEF; we = 1;
    @(negedge clk);
    we = 0;
    ra = 32'd5;
    #1;
    assert (rd == 32'hDEADBEEF)
      else $display("FAIL: Register 5 did not store value");

    // ---- Test 2: Writes disabled ----
    @(negedge clk);
    wa = 32'd6; wd = 32'h12345678; we = 0; // no write
    ra = 32'd6;
    #1;
    assert (rd !== 32'h12345678) // could be X or old value
      else $display("FAIL: Register 6 changed without write enable");

    // ---- Test 3: Writes to > SIZE ignored ----
    @(negedge clk);
    wa = 32'hffffffff; wd = 32'hCAFEBABE; we = 1;
    @(negedge clk);
    we = 0;
    ra = 32'hffffffff;
    #1;
    assert (rd == 32'd0)
      else $display("FAIL: Read from oversized address was not ignored");

    $display("Memory model tests finished.");
    $finish;
  end
    
endmodule : memory_model_tb

