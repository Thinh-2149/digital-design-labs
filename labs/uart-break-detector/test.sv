module tb;
reg clk;
reg reset;
reg rx;
wire [3:0] low_run;
wire break_active;
wire break_entry;
reg [3:0] expected_low_run;
reg expected_break_active;
reg expected_break_entry;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<62; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h",scenario,cycle,reset,rx,expected_low_run,expected_break_active,expected_break_entry);
  if(read_count!=7) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (low_run !== expected_low_run) $fatal(1,"scenario %0d cycle %0d low_run: got %0d expected %0d",scenario,cycle,low_run,expected_low_run);
  if (break_active !== expected_break_active) $fatal(1,"scenario %0d cycle %0d break_active: got %0d expected %0d",scenario,cycle,break_active,expected_break_active);
  if (break_entry !== expected_break_entry) $fatal(1,"scenario %0d cycle %0d break_entry: got %0d expected %0d",scenario,cycle,break_entry,expected_break_entry);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,rx,low_run,break_active,break_entry);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS uart-break-detector: %0d vectors",consumed);
 $finish;
end
endmodule
