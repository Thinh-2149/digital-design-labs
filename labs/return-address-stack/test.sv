`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg push;
reg pop;
reg [7:0] addr_in;
wire [2:0] depth;
wire [7:0] top;
wire [7:0] returned;
wire pop_valid;
reg [2:0] want_depth;
reg [7:0] want_top;
reg [7:0] want_returned;
reg want_pop_valid;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<122;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,push,pop,addr_in,want_depth,want_top,want_returned,want_pop_valid);
  if(fields_read!=10) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (depth !== want_depth) $fatal(1,"case %0d cycle %0d depth: got %0d expected %0d",scenario,cycle,depth,want_depth);
  if (top !== want_top) $fatal(1,"case %0d cycle %0d top: got %0d expected %0d",scenario,cycle,top,want_top);
  if (returned !== want_returned) $fatal(1,"case %0d cycle %0d returned: got %0d expected %0d",scenario,cycle,returned,want_returned);
  if (pop_valid !== want_pop_valid) $fatal(1,"case %0d cycle %0d pop_valid: got %0d expected %0d",scenario,cycle,pop_valid,want_pop_valid);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,push,pop,addr_in,depth,top,returned,pop_valid);
 end
 $fclose(fixture);
 $display("PASS return-address-stack: 122 vectors");
 $finish;
end
endmodule
