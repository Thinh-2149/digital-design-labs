module tb;
reg clk;
reg reset;
reg start;
reg sda_high;
reg scl_high;
wire scl_low;
wire sda_low;
wire busy;
wire [3:0] pulses;
wire recovered;
wire failed;
reg expected_scl_low;
reg expected_sda_low;
reg expected_busy;
reg [3:0] expected_pulses;
reg expected_recovered;
reg expected_failed;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<46; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,start,sda_high,scl_high,expected_scl_low,expected_sda_low,expected_busy,expected_pulses,expected_recovered,expected_failed);
  if(read_count!=12) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (scl_low !== expected_scl_low) $fatal(1,"scenario %0d cycle %0d scl_low: got %0d expected %0d",scenario,cycle,scl_low,expected_scl_low);
  if (sda_low !== expected_sda_low) $fatal(1,"scenario %0d cycle %0d sda_low: got %0d expected %0d",scenario,cycle,sda_low,expected_sda_low);
  if (busy !== expected_busy) $fatal(1,"scenario %0d cycle %0d busy: got %0d expected %0d",scenario,cycle,busy,expected_busy);
  if (pulses !== expected_pulses) $fatal(1,"scenario %0d cycle %0d pulses: got %0d expected %0d",scenario,cycle,pulses,expected_pulses);
  if (recovered !== expected_recovered) $fatal(1,"scenario %0d cycle %0d recovered: got %0d expected %0d",scenario,cycle,recovered,expected_recovered);
  if (failed !== expected_failed) $fatal(1,"scenario %0d cycle %0d failed: got %0d expected %0d",scenario,cycle,failed,expected_failed);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,start,sda_high,scl_high,scl_low,sda_low,busy,pulses,recovered,failed);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS i2c-bus-clear-sequencer: %0d vectors",consumed);
 $finish;
end
endmodule
