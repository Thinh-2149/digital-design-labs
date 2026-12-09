`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg write_en;
reg read_en;
reg [2:0] wa;
reg [2:0] ra;
reg [7:0] payload;
wire valid;
wire [7:0] value_out;
reg expected_valid;
reg [7:0] expected_value_out;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 clk=0;
 for(integer sample=0;sample<88;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,write_en,read_en,wa,ra,payload,expected_valid,expected_value_out);
  if(fields_read!=10) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (valid !== expected_valid) $fatal(1,"case %0d cycle %0d valid got %0d expected %0d",scenario,cycle,valid,expected_valid);
  if (value_out !== expected_value_out) $fatal(1,"case %0d cycle %0d value_out got %0d expected %0d",scenario,cycle,value_out,expected_value_out);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,write_en,read_en,wa,ra,payload,valid,value_out);
 end
 $fclose(fixture);
 $display("PASS dual-port-write-first-ram: 88 vectors");
 $finish;
end
endmodule
