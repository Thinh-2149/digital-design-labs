`timescale 1ns/1ps
module test;
 logic clk=0,reset,start; logic [7:0] dividend,divisor; wire [7:0] quotient,remainder; wire busy,done,divide_by_zero;
 circuit dut(.*);
 logic [36:0] cases [0:711];
 logic [18:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<712;i=i+1) begin
   {reset,start,dividend,divisor,expected}=cases[i];
   #5; clk=1; #5;
   if ({quotient,remainder,busy,done,divide_by_zero} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{quotient,remainder,busy,done,divide_by_zero});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,start,dividend,divisor},{quotient,remainder,busy,done,divide_by_zero});
   clk=0;
  end
  $fclose(trace); $display("PASS: 712 vectors"); $finish;
 end
endmodule
