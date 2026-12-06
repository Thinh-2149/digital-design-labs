module tb;
initial begin
  $dumpfile("trace.vcd");
  $dumpvars(0, tb);
end
reg [7:0] raw;
wire [7:0] corrected;
wire [3:0] count;
lab dut(.raw(raw),.corrected(corrected),.count(count));
initial begin
  raw=8'd55; #2; if (corrected !== 8'd63) $fatal(1,"thermometer-bubble-correction vector 771 corrected"); if (count !== 4'd6) $fatal(1,"thermometer-bubble-correction vector 771 count");
  raw=8'd31; #2; if (corrected !== 8'd31) $fatal(1,"thermometer-bubble-correction vector 772 corrected"); if (count !== 4'd5) $fatal(1,"thermometer-bubble-correction vector 772 count");
  raw=8'd99; #2; if (corrected !== 8'd99) $fatal(1,"thermometer-bubble-correction vector 773 corrected"); if (count !== 4'd4) $fatal(1,"thermometer-bubble-correction vector 773 count");
  $display("PASS thermometer-bubble-correction"); $finish;
end
endmodule
