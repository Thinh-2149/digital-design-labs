`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg [1:0] fmt;
reg [7:0] encoded;
wire [7:0] value;
wire negative;
reg [7:0] want_value;
reg want_negative;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<1035;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h",scenario,cycle,reset,fmt,encoded,want_value,want_negative);
  if(fields_read!=7) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (value !== want_value) $fatal(1,"case %0d cycle %0d value: got %0d expected %0d",scenario,cycle,value,want_value);
  if (negative !== want_negative) $fatal(1,"case %0d cycle %0d negative: got %0d expected %0d",scenario,cycle,negative,want_negative);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,fmt,encoded,value,negative);
 end
 $fclose(fixture);
 $display("PASS instruction-immediate-decoder: 1035 vectors");
 $finish;
end
endmodule
