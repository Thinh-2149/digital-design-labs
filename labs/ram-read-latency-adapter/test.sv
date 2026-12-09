`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg offer;
reg take;
reg [7:0] mem_data;
wire in_ready;
wire out_valid;
wire [7:0] value_out;
reg expected_in_ready;
reg expected_out_valid;
reg [7:0] expected_value_out;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 clk=0;
 for(integer sample=0;sample<88;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h",scenario,cycle,reset,offer,take,mem_data,expected_in_ready,expected_out_valid,expected_value_out);
  if(fields_read!=9) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (in_ready !== expected_in_ready) $fatal(1,"case %0d cycle %0d in_ready got %0d expected %0d",scenario,cycle,in_ready,expected_in_ready);
  if (out_valid !== expected_out_valid) $fatal(1,"case %0d cycle %0d out_valid got %0d expected %0d",scenario,cycle,out_valid,expected_out_valid);
  if (value_out !== expected_value_out) $fatal(1,"case %0d cycle %0d value_out got %0d expected %0d",scenario,cycle,value_out,expected_value_out);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,offer,take,mem_data,in_ready,out_valid,value_out);
 end
 $fclose(fixture);
 $display("PASS ram-read-latency-adapter: 88 vectors");
 $finish;
end
endmodule
