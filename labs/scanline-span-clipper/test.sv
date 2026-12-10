`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg [4:0] left;
reg [4:0] right;
reg [4:0] clip_l;
reg [4:0] clip_r;
wire draw;
wire [4:0] left_out;
wire [4:0] right_out;
wire [4:0] length;
reg want_draw;
reg [4:0] want_left_out;
reg [4:0] want_right_out;
reg [4:0] want_length;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<140;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,left,right,clip_l,clip_r,want_draw,want_left_out,want_right_out,want_length);
  if(fields_read!=11) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (draw !== want_draw) $fatal(1,"case %0d cycle %0d draw: got %0d expected %0d",scenario,cycle,draw,want_draw);
  if (left_out !== want_left_out) $fatal(1,"case %0d cycle %0d left_out: got %0d expected %0d",scenario,cycle,left_out,want_left_out);
  if (right_out !== want_right_out) $fatal(1,"case %0d cycle %0d right_out: got %0d expected %0d",scenario,cycle,right_out,want_right_out);
  if (length !== want_length) $fatal(1,"case %0d cycle %0d length: got %0d expected %0d",scenario,cycle,length,want_length);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,left,right,clip_l,clip_r,draw,left_out,right_out,length);
 end
 $fclose(fixture);
 $display("PASS scanline-span-clipper: 140 vectors");
 $finish;
end
endmodule
