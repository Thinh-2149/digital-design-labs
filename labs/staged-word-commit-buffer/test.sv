`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg put;
reg commit;
reg drop;
reg take;
reg [7:0] payload;
wire staged;
wire ready;
wire [7:0] visible;
reg expected_staged;
reg expected_ready;
reg [7:0] expected_visible;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 clk=0;
 for(integer sample=0;sample<88;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,put,commit,drop,take,payload,expected_staged,expected_ready,expected_visible);
  if(fields_read!=11) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (staged !== expected_staged) $fatal(1,"case %0d cycle %0d staged got %0d expected %0d",scenario,cycle,staged,expected_staged);
  if (ready !== expected_ready) $fatal(1,"case %0d cycle %0d ready got %0d expected %0d",scenario,cycle,ready,expected_ready);
  if (visible !== expected_visible) $fatal(1,"case %0d cycle %0d visible got %0d expected %0d",scenario,cycle,visible,expected_visible);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,put,commit,drop,take,payload,staged,ready,visible);
 end
 $fclose(fixture);
 $display("PASS staged-word-commit-buffer: 88 vectors");
 $finish;
end
endmodule
