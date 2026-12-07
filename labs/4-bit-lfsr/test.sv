`timescale 1ns/1ps
module test;
 logic clk=0,reset,load,enable; logic [3:0] seed; wire [3:0] state;
 circuit dut(.*);
 logic [10:0] cases [0:272];
 logic [3:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<273;i=i+1) begin
   {reset,load,enable,seed,expected}=cases[i];
   #5; clk=1; #5;
   if ({state} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{state});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,load,enable,seed},{state});
   clk=0;
  end
  $fclose(trace); $display("PASS: 273 vectors"); $finish;
 end
endmodule
