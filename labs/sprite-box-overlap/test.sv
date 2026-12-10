`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg [3:0] ax;
reg [3:0] ay;
reg [2:0] aw;
reg [2:0] ah;
reg [3:0] bx;
reg [3:0] by;
reg [2:0] bw;
reg [2:0] bh;
wire overlap;
wire [6:0] area;
reg want_overlap;
reg [6:0] want_area;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<132;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,ax,ay,aw,ah,bx,by,bw,bh,want_overlap,want_area);
  if(fields_read!=13) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (overlap !== want_overlap) $fatal(1,"case %0d cycle %0d overlap: got %0d expected %0d",scenario,cycle,overlap,want_overlap);
  if (area !== want_area) $fatal(1,"case %0d cycle %0d area: got %0d expected %0d",scenario,cycle,area,want_area);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,ax,ay,aw,ah,bx,by,bw,bh,overlap,area);
 end
 $fclose(fixture);
 $display("PASS sprite-box-overlap: 132 vectors");
 $finish;
end
endmodule
