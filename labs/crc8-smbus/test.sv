`timescale 1ns/1ps
module test;
 logic clk=0,reset,enable; logic [7:0] data_in,expected_crc; wire [7:0] crc; wire crc_match;
 circuit dut(.*);
 logic [26:0] cases [0:175];
 logic [8:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<176;i=i+1) begin
   {reset,enable,data_in,expected_crc,expected}=cases[i];
   #5; clk=1; #5;
   if ({crc,crc_match} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{crc,crc_match});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,enable,data_in,expected_crc},{crc,crc_match});
   clk=0;
  end
  $fclose(trace); $display("PASS: 176 vectors"); $finish;
 end
endmodule
