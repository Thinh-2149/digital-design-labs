`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg write_en;
reg read_en;
reg inj;
reg [3:0] addr;
reg [7:0] payload;
reg [12:0] mask;
wire valid;
wire corrected;
wire double_err;
wire [3:0] syndrome;
wire [7:0] value_out;
reg expected_valid;
reg expected_corrected;
reg expected_double_err;
reg [3:0] expected_syndrome;
reg [7:0] expected_value_out;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 clk=0;
 for(integer sample=0;sample<831;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,write_en,read_en,inj,addr,payload,mask,expected_valid,expected_corrected,expected_double_err,expected_syndrome,expected_value_out);
  if(fields_read!=14) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (valid !== expected_valid) $fatal(1,"case %0d cycle %0d valid got %0d expected %0d",scenario,cycle,valid,expected_valid);
  if (corrected !== expected_corrected) $fatal(1,"case %0d cycle %0d corrected got %0d expected %0d",scenario,cycle,corrected,expected_corrected);
  if (double_err !== expected_double_err) $fatal(1,"case %0d cycle %0d double_err got %0d expected %0d",scenario,cycle,double_err,expected_double_err);
  if (syndrome !== expected_syndrome) $fatal(1,"case %0d cycle %0d syndrome got %0d expected %0d",scenario,cycle,syndrome,expected_syndrome);
  if (value_out !== expected_value_out) $fatal(1,"case %0d cycle %0d value_out got %0d expected %0d",scenario,cycle,value_out,expected_value_out);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,write_en,read_en,inj,addr,payload,mask,valid,corrected,double_err,syndrome,value_out);
 end
 $fclose(fixture);
 $display("PASS secded-fault-matrix: 831 vectors");
 $finish;
end
endmodule
