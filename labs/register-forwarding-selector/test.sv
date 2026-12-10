`timescale 1ns/1ps
module tb;
reg clk;
reg reset;
reg [2:0] rs;
reg [7:0] rf_value;
reg young_en;
reg [2:0] young_rd;
reg [7:0] young_value;
reg old_en;
reg [2:0] old_rd;
reg [7:0] old_value;
wire [7:0] value;
wire [1:0] via;
reg [7:0] want_value;
reg [1:0] want_via;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 clk=0;
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 for(integer sample=0;sample<112;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,rs,rf_value,young_en,young_rd,young_value,old_en,old_rd,old_value,want_value,want_via);
  if(fields_read!=13) $fatal(1,"Fixture parse error at sample %0d",sample);
  #1; clk=1; #2; clk=0; #1;
  if (value !== want_value) $fatal(1,"case %0d cycle %0d value: got %0d expected %0d",scenario,cycle,value,want_value);
  if (via !== want_via) $fatal(1,"case %0d cycle %0d via: got %0d expected %0d",scenario,cycle,via,want_via);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,rs,rf_value,young_en,young_rd,young_value,old_en,old_rd,old_value,value,via);
 end
 $fclose(fixture);
 $display("PASS register-forwarding-selector: 112 vectors");
 $finish;
end
endmodule
