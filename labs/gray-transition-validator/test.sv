module tb;
initial begin
  $dumpfile("trace.vcd");
  $dumpvars(0, tb);
end
reg [7:0] before_word;
reg [7:0] after_word;
wire [7:0] changed;
wire violation;
lab dut(.before_word(before_word),.after_word(after_word),.changed(changed),.violation(violation));
initial begin
  before_word=8'd5; after_word=8'd5; #2; if (changed !== 8'd0) $fatal(1,"gray-transition-validator vector 806 changed"); if (violation !== 1'd0) $fatal(1,"gray-transition-validator vector 806 violation");
  before_word=8'd5; after_word=8'd7; #2; if (changed !== 8'd2) $fatal(1,"gray-transition-validator vector 807 changed"); if (violation !== 1'd0) $fatal(1,"gray-transition-validator vector 807 violation");
  before_word=8'd5; after_word=8'd2; #2; if (changed !== 8'd7) $fatal(1,"gray-transition-validator vector 808 changed"); if (violation !== 1'd1) $fatal(1,"gray-transition-validator vector 808 violation");
  $display("PASS gray-transition-validator"); $finish;
end
endmodule
