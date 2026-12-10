`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg request;
reg [7:0] address;
reg mem_enable;
wire ready;
wire response;
wire hit;
wire [7:0] data;
wire mem_req;
wire [7:0] mem_addr;
wire [7:0] cold;
wire [7:0] conflict;
wire [7:0] hits;
reg want_ready;
reg want_response;
reg want_hit;
reg [7:0] want_data;
reg want_mem_req;
reg [7:0] want_mem_addr;
reg [7:0] want_cold;
reg [7:0] want_conflict;
reg [7:0] want_hits;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<106;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,request,address,mem_enable,want_ready,want_response,want_hit,want_data,want_mem_req,want_mem_addr,want_cold,want_conflict,want_hits);
  if(fields_read!=15) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (ready !== want_ready) $fatal(1,"case %0d cycle %0d ready: got %0d expected %0d",scenario,cycle,ready,want_ready);
  if (response !== want_response) $fatal(1,"case %0d cycle %0d response: got %0d expected %0d",scenario,cycle,response,want_response);
  if (hit !== want_hit) $fatal(1,"case %0d cycle %0d hit: got %0d expected %0d",scenario,cycle,hit,want_hit);
  if (data !== want_data) $fatal(1,"case %0d cycle %0d data: got %0d expected %0d",scenario,cycle,data,want_data);
  if (mem_req !== want_mem_req) $fatal(1,"case %0d cycle %0d mem_req: got %0d expected %0d",scenario,cycle,mem_req,want_mem_req);
  if (mem_addr !== want_mem_addr) $fatal(1,"case %0d cycle %0d mem_addr: got %0d expected %0d",scenario,cycle,mem_addr,want_mem_addr);
  if (cold !== want_cold) $fatal(1,"case %0d cycle %0d cold: got %0d expected %0d",scenario,cycle,cold,want_cold);
  if (conflict !== want_conflict) $fatal(1,"case %0d cycle %0d conflict: got %0d expected %0d",scenario,cycle,conflict,want_conflict);
  if (hits !== want_hits) $fatal(1,"case %0d cycle %0d hits: got %0d expected %0d",scenario,cycle,hits,want_hits);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,request,address,mem_enable,ready,response,hit,data,mem_req,mem_addr,cold,conflict,hits);
 end
 $fclose(fixture);
 $display("PASS cache-replacement-trace: 106 vectors");
 $finish;
end
endmodule
