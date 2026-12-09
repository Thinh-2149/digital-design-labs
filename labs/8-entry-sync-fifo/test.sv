`timescale 1ns/1ps
module test;
  reg clk = 0, reset = 1, push = 0, pop = 0;
  reg [7:0] data_in = 0;
  wire [7:0] data_out;
  wire read_valid, empty, full;
  wire [3:0] count;
  circuit dut(.*);

  integer expected_count = 0, expected_data = 0;
  integer model [0:7];
  integer file, checks = 0, emitted = 0, i;
  reg [31:0] rng = 32'hf1204829;

  task tick;
    begin #5; clk = 1; #5; clk = 0; end
  endtask
  task restart;
    begin
      reset = 1; tick(); reset = 0;
      expected_count = 0; expected_data = 0;
      if (count !== 0 || empty !== 1 || full !== 0 || read_valid !== 0 || data_out !== 0)
        $fatal(1, "Reset did not clear FIFO state");
    end
  endtask
  task cycle(input integer scenario, wr, rd, value);
    integer j;
    reg take, put;
    begin
      push = wr; pop = rd; data_in = value;
      take = rd && expected_count != 0;
      put = wr && (expected_count != 8 || take);
      if (take) begin
        expected_data = model[0];
        for (j = 0; j < 7; j = j + 1) model[j] = model[j + 1];
        expected_count = expected_count - 1;
      end
      if (put) begin
        model[expected_count] = value;
        expected_count = expected_count + 1;
      end
      tick();
      if (count !== expected_count[3:0] || empty !== (expected_count == 0)
          || full !== (expected_count == 8) || read_valid !== take
          || data_out !== expected_data[7:0])
        $fatal(1, "FIFO mismatch at cycle %0d", checks);
      if (scenario >= 0) begin
        if (emitted != 0) $fwrite(file, ",");
        $fwrite(file, "[%0d,%0d,%0d,%0d,%0d,%0d,%0d]",
          scenario, wr, rd, value, count, read_valid, data_out);
        emitted = emitted + 1;
      end
      checks = checks + 1;
    end
  endtask

  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0, test);
    file = $fopen("vectors.json", "w");
    if (!file) $fatal(1, "Cannot open vectors.json");
    $fwrite(file, "[");
    restart(); cycle(0,0,1,0);
    cycle(0,1,0,42); cycle(0,1,0,99); cycle(0,0,1,0); cycle(0,0,1,0);
    restart();
    for (i=0; i<8; i=i+1) cycle(1,1,0,20+i);
    cycle(1,1,0,90); cycle(1,1,1,99);
    for (i=0; i<8; i=i+1) cycle(1,0,1,0);
    restart(); cycle(2,1,1,65); cycle(2,1,1,66); cycle(2,0,1,0);
    restart();
    for (i=0; i<512; i=i+1) begin
      rng = (rng << 1) ^ (rng[31] ? 32'h04c11db7 : 32'b0);
      cycle(-1,rng[10],rng[19],{24'b0,rng[7:0]});
    end
    $fdisplay(file, "]"); $fclose(file);
    $display("PASS: %0d FIFO cycles including full, empty and pointer wraparound", checks);
    $finish;
  end
endmodule
