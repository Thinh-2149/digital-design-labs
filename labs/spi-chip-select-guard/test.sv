module tb;
reg clk;
reg reset;
reg cs_n;
wire [1:0] guard_left;
wire allow_start;
reg [1:0] expected_guard_left;
reg expected_allow_start;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<22; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h",scenario,cycle,reset,cs_n,expected_guard_left,expected_allow_start);
  if(read_count!=6) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (guard_left !== expected_guard_left) $fatal(1,"scenario %0d cycle %0d guard_left: got %0d expected %0d",scenario,cycle,guard_left,expected_guard_left);
  if (allow_start !== expected_allow_start) $fatal(1,"scenario %0d cycle %0d allow_start: got %0d expected %0d",scenario,cycle,allow_start,expected_allow_start);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,cs_n,guard_left,allow_start);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS spi-chip-select-guard: %0d vectors",consumed);
 $finish;
end
endmodule
