`timescale 1ns/1ps
module test;
 logic clk=0,reset,enable; logic [7:0] sample_in; wire [7:0] filtered;
 circuit dut(.*);
 logic [17:0] cases [0:157];
 logic [7:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<158;i=i+1) begin
   {reset,enable,sample_in,expected}=cases[i];
   #5; clk=1; #5;
   if ({filtered} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{filtered});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,enable,sample_in},{filtered});
   clk=0;
  end
  $fclose(trace); $display("PASS: 158 vectors"); $finish;
 end
endmodule
