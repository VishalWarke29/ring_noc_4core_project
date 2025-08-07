// tb_noc_top.sv
`timescale 1ns/1ps

import noc_test_pkg::*;

module tb_noc_top;

  logic clk;
  logic rst;

  // Clock Generation
  initial clk = 0;
  always #5 clk = ~clk;  // 100MHz clock => 10ns period

  // Reset Sequence
  initial begin
    rst = 1;
    #20;
    rst = 0;
  end

  // Instantiate the DUT
  noc_top dut (
    .clk(clk),
    .rst(rst)
  );

  // Simulation Time Limit
  initial begin
    $display("=== Starting Ring NoC Simulation ===");
    #500;
    $display("=== Ending Simulation ===");
    $finish;
  end

  // Optional: dump waveforms
  initial begin
    $dumpfile("sim/noc_top.vcd");
    $dumpvars(0, tb_noc_top);
  end

endmodule