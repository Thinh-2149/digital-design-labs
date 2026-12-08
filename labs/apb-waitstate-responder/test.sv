module tb;
reg clk;
reg reset;
reg psel;
reg penable;
reg [2:0] wait_cfg;
wire [2:0] remaining;
wire complete;
reg [2:0] expected_remaining;
reg expected_complete;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<24; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h %h",scenario,cycle,reset,psel,penable,wait_cfg,expected_remaining,expected_complete);
  if(read_count!=8) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (remaining !== expected_remaining) $fatal(1,"scenario %0d cycle %0d remaining: got %0d expected %0d",scenario,cycle,remaining,expected_remaining);
  if (complete !== expected_complete) $fatal(1,"scenario %0d cycle %0d complete: got %0d expected %0d",scenario,cycle,complete,expected_complete);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,psel,penable,wait_cfg,remaining,complete);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS apb-waitstate-responder: %0d vectors",consumed);
 $finish;
end
endmodule
