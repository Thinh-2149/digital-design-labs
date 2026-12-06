module tb;
initial begin
  $dumpfile("trace.vcd");
  $dumpvars(0, tb);
end
reg clk;
reg reset_n;
wire [1:0] stages;
wire ready;
lab dut(.clk(clk),.reset_n(reset_n),.stages(stages),.ready(ready));
initial begin
  clk=0;
  reset_n=1'd0; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd0) $fatal(1,"reset-release-synchronizer vector 809 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 809 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd1) $fatal(1,"reset-release-synchronizer vector 810 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 810 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd3) $fatal(1,"reset-release-synchronizer vector 811 stages"); if (ready !== 1'd1) $fatal(1,"reset-release-synchronizer vector 811 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd3) $fatal(1,"reset-release-synchronizer vector 812 stages"); if (ready !== 1'd1) $fatal(1,"reset-release-synchronizer vector 812 ready");
  reset_n=1'd0; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd0) $fatal(1,"reset-release-synchronizer vector 813 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 813 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd1) $fatal(1,"reset-release-synchronizer vector 814 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 814 ready");
  reset_n=1'd0; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd0) $fatal(1,"reset-release-synchronizer vector 815 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 815 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd1) $fatal(1,"reset-release-synchronizer vector 816 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 816 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd3) $fatal(1,"reset-release-synchronizer vector 817 stages"); if (ready !== 1'd1) $fatal(1,"reset-release-synchronizer vector 817 ready");
  reset_n=1'd0; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd0) $fatal(1,"reset-release-synchronizer vector 818 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 818 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd1) $fatal(1,"reset-release-synchronizer vector 819 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 819 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd3) $fatal(1,"reset-release-synchronizer vector 820 stages"); if (ready !== 1'd1) $fatal(1,"reset-release-synchronizer vector 820 ready");
  reset_n=1'd0; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd0) $fatal(1,"reset-release-synchronizer vector 821 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 821 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd1) $fatal(1,"reset-release-synchronizer vector 822 stages"); if (ready !== 1'd0) $fatal(1,"reset-release-synchronizer vector 822 ready");
  reset_n=1'd1; #2; clk=1; #2; clk=0; #1; if (stages !== 2'd3) $fatal(1,"reset-release-synchronizer vector 823 stages"); if (ready !== 1'd1) $fatal(1,"reset-release-synchronizer vector 823 ready");
  $display("PASS reset-release-synchronizer"); $finish;
end
endmodule
