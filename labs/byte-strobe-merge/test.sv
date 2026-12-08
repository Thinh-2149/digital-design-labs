module tb;
reg clk;
reg reset;
reg [31:0] old;
reg [31:0] new_data;
reg [3:0] mask;
wire [31:0] merged;
reg [31:0] expected_merged;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<119; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h",scenario,cycle,reset,old,new_data,mask,expected_merged);
  if(read_count!=7) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (merged !== expected_merged) $fatal(1,"scenario %0d cycle %0d merged: got %0d expected %0d",scenario,cycle,merged,expected_merged);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,old,new_data,mask,merged);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS byte-strobe-merge: %0d vectors",consumed);
 $finish;
end
endmodule
