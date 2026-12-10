`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg tick_en;
wire [3:0] x;
wire [2:0] y;
wire visible;
wire hsync;
wire vsync;
reg [3:0] want_x;
reg [2:0] want_y;
reg want_visible;
reg want_hsync;
reg want_vsync;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<309;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h",scenario,cycle,reset,tick_en,want_x,want_y,want_visible,want_hsync,want_vsync);
  if(fields_read!=9) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (x !== want_x) $fatal(1,"case %0d cycle %0d x: got %0d expected %0d",scenario,cycle,x,want_x);
  if (y !== want_y) $fatal(1,"case %0d cycle %0d y: got %0d expected %0d",scenario,cycle,y,want_y);
  if (visible !== want_visible) $fatal(1,"case %0d cycle %0d visible: got %0d expected %0d",scenario,cycle,visible,want_visible);
  if (hsync !== want_hsync) $fatal(1,"case %0d cycle %0d hsync: got %0d expected %0d",scenario,cycle,hsync,want_hsync);
  if (vsync !== want_vsync) $fatal(1,"case %0d cycle %0d vsync: got %0d expected %0d",scenario,cycle,vsync,want_vsync);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,tick_en,x,y,visible,hsync,vsync);
 end
 $fclose(fixture);
 $display("PASS raster-blanking-timing: 309 vectors");
 $finish;
end
endmodule
