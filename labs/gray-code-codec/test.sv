`timescale 1ns/1ps
module test;
 logic [3:0] binary_in, gray_in; wire [3:0] gray_out,binary_out;
 circuit dut(.*);
 logic [15:0] cases [0:15];
 logic [7:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<16;i=i+1) begin
   {binary_in,gray_in,expected}=cases[i];
   #5;
   if ({gray_out,binary_out} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{gray_out,binary_out});
   $fdisplay(trace,"%0d\t%h\t%h",i,{binary_in,gray_in},{gray_out,binary_out});
  end
  $fclose(trace); $display("PASS: 16 vectors"); $finish;
 end
endmodule
