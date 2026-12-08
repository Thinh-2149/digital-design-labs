module tb;
reg clk;
reg reset;
reg rx;
wire rx_valid;
wire framing_error;
wire [7:0] data_out;
wire [7:0] good_total;
wire [7:0] bad_total;
reg expected_rx_valid;
reg expected_framing_error;
reg [7:0] expected_data_out;
reg [7:0] expected_good_total;
reg [7:0] expected_bad_total;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<404; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h",scenario,cycle,reset,rx,expected_rx_valid,expected_framing_error,expected_data_out,expected_good_total,expected_bad_total);
  if(read_count!=9) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (rx_valid !== expected_rx_valid) $fatal(1,"scenario %0d cycle %0d rx_valid: got %0d expected %0d",scenario,cycle,rx_valid,expected_rx_valid);
  if (framing_error !== expected_framing_error) $fatal(1,"scenario %0d cycle %0d framing_error: got %0d expected %0d",scenario,cycle,framing_error,expected_framing_error);
  if (data_out !== expected_data_out) $fatal(1,"scenario %0d cycle %0d data_out: got %0d expected %0d",scenario,cycle,data_out,expected_data_out);
  if (good_total !== expected_good_total) $fatal(1,"scenario %0d cycle %0d good_total: got %0d expected %0d",scenario,cycle,good_total,expected_good_total);
  if (bad_total !== expected_bad_total) $fatal(1,"scenario %0d cycle %0d bad_total: got %0d expected %0d",scenario,cycle,bad_total,expected_bad_total);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,rx,rx_valid,framing_error,data_out,good_total,bad_total);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS uart-framing-inspector: %0d vectors",consumed);
 $finish;
end
endmodule
