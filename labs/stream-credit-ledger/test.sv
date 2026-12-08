module tb;
reg clk;
reg reset;
reg issue;
reg returned;
wire [2:0] credits;
wire empty;
wire sent;
reg [2:0] expected_credits;
reg expected_empty;
reg expected_sent;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<118; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h %h",scenario,cycle,reset,issue,returned,expected_credits,expected_empty,expected_sent);
  if(read_count!=8) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (credits !== expected_credits) $fatal(1,"scenario %0d cycle %0d credits: got %0d expected %0d",scenario,cycle,credits,expected_credits);
  if (empty !== expected_empty) $fatal(1,"scenario %0d cycle %0d empty: got %0d expected %0d",scenario,cycle,empty,expected_empty);
  if (sent !== expected_sent) $fatal(1,"scenario %0d cycle %0d sent: got %0d expected %0d",scenario,cycle,sent,expected_sent);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,issue,returned,credits,empty,sent);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS stream-credit-ledger: %0d vectors",consumed);
 $finish;
end
endmodule
