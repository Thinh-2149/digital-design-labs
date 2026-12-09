`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg promote;
reg reader_busy;
wire read_bank;
wire write_bank;
wire switched;
reg expected_read_bank;
reg expected_write_bank;
reg expected_switched;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 clk=0;
 for(integer sample=0;sample<89;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h",scenario,cycle,reset,promote,reader_busy,expected_read_bank,expected_write_bank,expected_switched);
  if(fields_read!=8) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (read_bank !== expected_read_bank) $fatal(1,"case %0d cycle %0d read_bank got %0d expected %0d",scenario,cycle,read_bank,expected_read_bank);
  if (write_bank !== expected_write_bank) $fatal(1,"case %0d cycle %0d write_bank got %0d expected %0d",scenario,cycle,write_bank,expected_write_bank);
  if (switched !== expected_switched) $fatal(1,"case %0d cycle %0d switched got %0d expected %0d",scenario,cycle,switched,expected_switched);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,promote,reader_busy,read_bank,write_bank,switched);
 end
 $fclose(fixture);
 $display("PASS ping-pong-bank-controller: 89 vectors");
 $finish;
end
endmodule
