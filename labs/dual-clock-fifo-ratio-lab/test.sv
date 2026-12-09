`timescale 1ns/1ps
module tb;
reg wclk;
reg rclk;
reg reset;
reg src_tick;
reg dst_tick;
reg push;
reg pop;
reg [7:0] value_in;
wire full;
wire empty;
wire valid;
wire [7:0] value_out;
reg expected_full;
reg expected_empty;
reg expected_valid;
reg [7:0] expected_value_out;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 wclk=0; rclk=0;
 for(integer sample=0;sample<705;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,src_tick,dst_tick,push,pop,value_in,expected_full,expected_empty,expected_valid,expected_value_out);
  if(fields_read!=12) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; wclk=src_tick; #1; wclk=0; rclk=dst_tick; #1; rclk=0; #1;
  if (full !== expected_full) $fatal(1,"case %0d cycle %0d full got %0d expected %0d",scenario,cycle,full,expected_full);
  if (empty !== expected_empty) $fatal(1,"case %0d cycle %0d empty got %0d expected %0d",scenario,cycle,empty,expected_empty);
  if (valid !== expected_valid) $fatal(1,"case %0d cycle %0d valid got %0d expected %0d",scenario,cycle,valid,expected_valid);
  if (value_out !== expected_value_out) $fatal(1,"case %0d cycle %0d value_out got %0d expected %0d",scenario,cycle,value_out,expected_value_out);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,src_tick,dst_tick,push,pop,value_in,full,empty,valid,value_out);
 end
 $fclose(fixture);
 $display("PASS dual-clock-fifo-ratio-lab: 705 vectors");
 $finish;
end
endmodule
