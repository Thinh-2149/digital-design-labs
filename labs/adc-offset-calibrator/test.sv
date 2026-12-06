module tb;
initial begin
  $dumpfile("trace.vcd");
  $dumpvars(0, tb);
end
reg signed [7:0] raw;
reg signed [7:0] offset;
wire signed [7:0] corrected;
wire clipped;
lab dut(.raw(raw),.offset(offset),.corrected(corrected),.clipped(clipped));
initial begin
  raw=8'sd12; offset=8'sd12; #2; if (corrected !== 8'sd0) $fatal(1,"adc-offset-calibrator vector 774 corrected"); if (clipped !== 1'd0) $fatal(1,"adc-offset-calibrator vector 774 clipped");
  raw=8'sd32; offset=8'sd12; #2; if (corrected !== 8'sd20) $fatal(1,"adc-offset-calibrator vector 775 corrected"); if (clipped !== 1'd0) $fatal(1,"adc-offset-calibrator vector 775 clipped");
  raw=8'sd120; offset=-8'sd18; #2; if (corrected !== 8'sd127) $fatal(1,"adc-offset-calibrator vector 776 corrected"); if (clipped !== 1'd1) $fatal(1,"adc-offset-calibrator vector 776 clipped");
  raw=-8'sd120; offset=8'sd20; #2; if (corrected !== -8'sd128) $fatal(1,"adc-offset-calibrator vector 777 corrected"); if (clipped !== 1'd1) $fatal(1,"adc-offset-calibrator vector 777 clipped");
  $display("PASS adc-offset-calibrator"); $finish;
end
endmodule
