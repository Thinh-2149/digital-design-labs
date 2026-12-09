`timescale 1ns/1ps
module tb;
reg wclk;
reg rclk;
reg reset;
reg src_tick;
reg dst_tick;
reg fire;
wire toggle;
wire seen;
wire event_out;
reg expected_toggle;
reg expected_seen;
reg expected_event_out;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 wclk=0; rclk=0;
 for(integer sample=0;sample<258;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h",scenario,cycle,reset,src_tick,dst_tick,fire,expected_toggle,expected_seen,expected_event_out);
  if(fields_read!=9) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; wclk=src_tick; #1; wclk=0; rclk=dst_tick; #1; rclk=0; #1;
  if (toggle !== expected_toggle) $fatal(1,"case %0d cycle %0d toggle got %0d expected %0d",scenario,cycle,toggle,expected_toggle);
  if (seen !== expected_seen) $fatal(1,"case %0d cycle %0d seen got %0d expected %0d",scenario,cycle,seen,expected_seen);
  if (event_out !== expected_event_out) $fatal(1,"case %0d cycle %0d event_out got %0d expected %0d",scenario,cycle,event_out,expected_event_out);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,src_tick,dst_tick,fire,toggle,seen,event_out);
 end
 $fclose(fixture);
 $display("PASS cdc-pulse-toggle-bridge: 258 vectors");
 $finish;
end
endmodule
