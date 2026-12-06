module tb;
initial begin
  $dumpfile("trace.vcd");
  $dumpvars(0, tb);
end
reg clk;
reg reset;
reg new_window;
reg valid;
reg [7:0] sample;
wire [7:0] peak;
wire seen;
lab dut(.clk(clk),.reset(reset),.new_window(new_window),.valid(valid),.sample(sample),.peak(peak),.seen(seen));
initial begin
  clk=0;
  reset=1'd1; new_window=1'd0; valid=1'd0; sample=8'd0; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd0) $fatal(1,"window-peak-detector vector 793 peak"); if (seen !== 1'd0) $fatal(1,"window-peak-detector vector 793 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd5; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd5) $fatal(1,"window-peak-detector vector 794 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 794 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd40; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd40) $fatal(1,"window-peak-detector vector 795 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 795 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd28; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd40) $fatal(1,"window-peak-detector vector 796 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 796 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd99; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd99) $fatal(1,"window-peak-detector vector 797 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 797 seen");
  reset=1'd1; new_window=1'd0; valid=1'd0; sample=8'd0; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd0) $fatal(1,"window-peak-detector vector 798 peak"); if (seen !== 1'd0) $fatal(1,"window-peak-detector vector 798 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd255; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd255) $fatal(1,"window-peak-detector vector 799 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 799 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd12; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd255) $fatal(1,"window-peak-detector vector 800 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 800 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd11; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd255) $fatal(1,"window-peak-detector vector 801 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 801 seen");
  reset=1'd1; new_window=1'd0; valid=1'd0; sample=8'd0; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd0) $fatal(1,"window-peak-detector vector 802 peak"); if (seen !== 1'd0) $fatal(1,"window-peak-detector vector 802 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd42; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd42) $fatal(1,"window-peak-detector vector 803 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 803 seen");
  reset=1'd0; new_window=1'd1; valid=1'd1; sample=8'd10; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd0) $fatal(1,"window-peak-detector vector 804 peak"); if (seen !== 1'd0) $fatal(1,"window-peak-detector vector 804 seen");
  reset=1'd0; new_window=1'd0; valid=1'd1; sample=8'd75; #2; clk=1; #2; clk=0; #1; if (peak !== 8'd75) $fatal(1,"window-peak-detector vector 805 peak"); if (seen !== 1'd1) $fatal(1,"window-peak-detector vector 805 seen");
  $display("PASS window-peak-detector"); $finish;
end
endmodule
