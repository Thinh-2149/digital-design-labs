`timescale 1ns/1ps
module test;
 logic [3:0] data_in; logic [6:0] received; wire [6:0] codeword,corrected; wire [2:0] syndrome; wire [3:0] decoded;
 circuit dut(.*);
 logic [31:0] cases [0:127];
 logic [20:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<128;i=i+1) begin
   {data_in,received,expected}=cases[i];
   #5;
   if ({codeword,corrected,syndrome,decoded} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{codeword,corrected,syndrome,decoded});
   $fdisplay(trace,"%0d\t%h\t%h",i,{data_in,received},{codeword,corrected,syndrome,decoded});
  end
  $fclose(trace); $display("PASS: 128 vectors"); $finish;
 end
endmodule
