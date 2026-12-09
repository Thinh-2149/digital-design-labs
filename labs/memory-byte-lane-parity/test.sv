`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg [31:0] word;
reg [3:0] parity_in;
wire [3:0] parity_expected;
wire [3:0] mismatch;
reg [3:0] expected_parity_expected;
reg [3:0] expected_mismatch;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 clk=0;
 for(integer sample=0;sample<91;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h",scenario,cycle,reset,word,parity_in,expected_parity_expected,expected_mismatch);
  if(fields_read!=7) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (parity_expected !== expected_parity_expected) $fatal(1,"case %0d cycle %0d parity_expected got %0d expected %0d",scenario,cycle,parity_expected,expected_parity_expected);
  if (mismatch !== expected_mismatch) $fatal(1,"case %0d cycle %0d mismatch got %0d expected %0d",scenario,cycle,mismatch,expected_mismatch);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,word,parity_in,parity_expected,mismatch);
 end
 $fclose(fixture);
 $display("PASS memory-byte-lane-parity: 91 vectors");
 $finish;
end
endmodule
