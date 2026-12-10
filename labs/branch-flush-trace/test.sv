`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg step;
reg [7:0] rom0;
reg [7:0] rom1;
reg [7:0] rom2;
reg [7:0] rom3;
reg [7:0] rom4;
reg [7:0] rom5;
reg [7:0] rom6;
reg [7:0] rom7;
reg [7:0] rom8;
reg [7:0] rom9;
reg [7:0] rom10;
reg [7:0] rom11;
reg [7:0] rom12;
reg [7:0] rom13;
reg [7:0] rom14;
reg [7:0] rom15;
wire [3:0] fetch;
wire [3:0] acc;
wire halt;
wire retired;
wire [3:0] ret_pc;
wire flushed;
wire forwarded;
wire [7:0] flush_count;
reg [3:0] want_fetch;
reg [3:0] want_acc;
reg want_halt;
reg want_retired;
reg [3:0] want_ret_pc;
reg want_flushed;
reg want_forwarded;
reg [7:0] want_flush_count;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<93;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,step,rom0,rom1,rom2,rom3,rom4,rom5,rom6,rom7,rom8,rom9,rom10,rom11,rom12,rom13,rom14,rom15,want_fetch,want_acc,want_halt,want_retired,want_ret_pc,want_flushed,want_forwarded,want_flush_count);
  if(fields_read!=28) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (fetch !== want_fetch) $fatal(1,"case %0d cycle %0d fetch: got %0d expected %0d",scenario,cycle,fetch,want_fetch);
  if (acc !== want_acc) $fatal(1,"case %0d cycle %0d acc: got %0d expected %0d",scenario,cycle,acc,want_acc);
  if (halt !== want_halt) $fatal(1,"case %0d cycle %0d halt: got %0d expected %0d",scenario,cycle,halt,want_halt);
  if (retired !== want_retired) $fatal(1,"case %0d cycle %0d retired: got %0d expected %0d",scenario,cycle,retired,want_retired);
  if (ret_pc !== want_ret_pc) $fatal(1,"case %0d cycle %0d ret_pc: got %0d expected %0d",scenario,cycle,ret_pc,want_ret_pc);
  if (flushed !== want_flushed) $fatal(1,"case %0d cycle %0d flushed: got %0d expected %0d",scenario,cycle,flushed,want_flushed);
  if (forwarded !== want_forwarded) $fatal(1,"case %0d cycle %0d forwarded: got %0d expected %0d",scenario,cycle,forwarded,want_forwarded);
  if (flush_count !== want_flush_count) $fatal(1,"case %0d cycle %0d flush_count: got %0d expected %0d",scenario,cycle,flush_count,want_flush_count);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,step,rom0,rom1,rom2,rom3,rom4,rom5,rom6,rom7,rom8,rom9,rom10,rom11,rom12,rom13,rom14,rom15,fetch,acc,halt,retired,ret_pc,flushed,forwarded,flush_count);
 end
 $fclose(fixture);
 $display("PASS branch-flush-trace: 93 vectors");
 $finish;
end
endmodule
