module tb;
initial begin
  $dumpfile("trace.vcd");
  $dumpvars(0, tb);
end
reg clk;
reg reset;
reg enable;
reg phase;
reg signed [7:0] sample;
wire signed [15:0] acc;
lab dut(.clk(clk),.reset(reset),.enable(enable),.phase(phase),.sample(sample),.acc(acc));
initial begin
  clk=0;
  reset=1'd1; enable=1'd0; phase=1'd0; sample=8'sd0; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd0) $fatal(1,"chopper-demodulator vector 778 acc");
  reset=1'd0; enable=1'd1; phase=1'd0; sample=8'sd16; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd16) $fatal(1,"chopper-demodulator vector 779 acc");
  reset=1'd0; enable=1'd1; phase=1'd1; sample=8'sd16; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd0) $fatal(1,"chopper-demodulator vector 780 acc");
  reset=1'd0; enable=1'd1; phase=1'd0; sample=8'sd16; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd16) $fatal(1,"chopper-demodulator vector 781 acc");
  reset=1'd0; enable=1'd1; phase=1'd1; sample=8'sd16; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd0) $fatal(1,"chopper-demodulator vector 782 acc");
  reset=1'd1; enable=1'd0; phase=1'd0; sample=8'sd0; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd0) $fatal(1,"chopper-demodulator vector 783 acc");
  reset=1'd0; enable=1'd1; phase=1'd0; sample=8'sd31; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd31) $fatal(1,"chopper-demodulator vector 784 acc");
  reset=1'd0; enable=1'd1; phase=1'd1; sample=8'sd9; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd22) $fatal(1,"chopper-demodulator vector 785 acc");
  reset=1'd0; enable=1'd1; phase=1'd0; sample=8'sd31; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd53) $fatal(1,"chopper-demodulator vector 786 acc");
  reset=1'd0; enable=1'd1; phase=1'd1; sample=8'sd9; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd44) $fatal(1,"chopper-demodulator vector 787 acc");
  reset=1'd1; enable=1'd0; phase=1'd0; sample=8'sd0; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd0) $fatal(1,"chopper-demodulator vector 788 acc");
  reset=1'd0; enable=1'd1; phase=1'd0; sample=-8'sd128; #2; clk=1; #2; clk=0; #1; if (acc !== -16'sd128) $fatal(1,"chopper-demodulator vector 789 acc");
  reset=1'd0; enable=1'd1; phase=1'd1; sample=-8'sd128; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd0) $fatal(1,"chopper-demodulator vector 790 acc");
  reset=1'd0; enable=1'd1; phase=1'd0; sample=-8'sd128; #2; clk=1; #2; clk=0; #1; if (acc !== -16'sd128) $fatal(1,"chopper-demodulator vector 791 acc");
  reset=1'd0; enable=1'd1; phase=1'd1; sample=-8'sd128; #2; clk=1; #2; clk=0; #1; if (acc !== 16'sd0) $fatal(1,"chopper-demodulator vector 792 acc");
  $display("PASS chopper-demodulator"); $finish;
end
endmodule
