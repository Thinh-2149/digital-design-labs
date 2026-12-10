`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg load_valid;
reg [2:0] load_rd;
reg consumer_valid;
reg [2:0] rs_a;
reg [2:0] rs_b;
reg use_a;
reg use_b;
wire stall;
wire pc_advance;
wire bubble;
reg want_stall;
reg want_pc_advance;
reg want_bubble;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<519;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,load_valid,load_rd,consumer_valid,rs_a,rs_b,use_a,use_b,want_stall,want_pc_advance,want_bubble);
  if(fields_read!=13) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (stall !== want_stall) $fatal(1,"case %0d cycle %0d stall: got %0d expected %0d",scenario,cycle,stall,want_stall);
  if (pc_advance !== want_pc_advance) $fatal(1,"case %0d cycle %0d pc_advance: got %0d expected %0d",scenario,cycle,pc_advance,want_pc_advance);
  if (bubble !== want_bubble) $fatal(1,"case %0d cycle %0d bubble: got %0d expected %0d",scenario,cycle,bubble,want_bubble);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,load_valid,load_rd,consumer_valid,rs_a,rs_b,use_a,use_b,stall,pc_advance,bubble);
 end
 $fclose(fixture);
 $display("PASS load-use-interlock: 519 vectors");
 $finish;
end
endmodule
