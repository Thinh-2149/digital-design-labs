`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg push;
reg pop;
wire [3:0] count;
wire almost_empty;
wire almost_full;
reg [3:0] expected_count;
reg expected_almost_empty;
reg expected_almost_full;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 clk=0;
 for(integer sample=0;sample<136;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h",scenario,cycle,reset,push,pop,expected_count,expected_almost_empty,expected_almost_full);
  if(fields_read!=8) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (count !== expected_count) $fatal(1,"case %0d cycle %0d count got %0d expected %0d",scenario,cycle,count,expected_count);
  if (almost_empty !== expected_almost_empty) $fatal(1,"case %0d cycle %0d almost_empty got %0d expected %0d",scenario,cycle,almost_empty,expected_almost_empty);
  if (almost_full !== expected_almost_full) $fatal(1,"case %0d cycle %0d almost_full got %0d expected %0d",scenario,cycle,almost_full,expected_almost_full);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,push,pop,count,almost_empty,almost_full);
 end
 $fclose(fixture);
 $display("PASS sync-fifo-watermark: 136 vectors");
 $finish;
end
endmodule
