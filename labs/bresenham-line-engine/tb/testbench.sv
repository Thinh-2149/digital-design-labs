`timescale 1ns/1ps
module testbench;
  logic clk=0, reset=1;
  logic start=0,advance=0; logic [3:0] x0=2,y0=3,x1=6,y1=3; wire [3:0] x,y; wire valid;
  bresenham_line_engine dut(.*);
  task tick;
    begin #2; clk=1; #2; clk=0; #2; end
  endtask
  initial begin
    $dumpfile("build/trace.vcd");
    $dumpvars(0,testbench);
    tick;
    reset=0;
    start=1; tick; start=0; advance=1;
for(integer i=0;i<5;i++) begin if(!valid || x!=2+i || y!=3) $fatal;
 $display("ROW %0d %0d %0d %0d",i+1,x,y,$signed(dut.err)); tick; end
if(valid) $fatal;
x0=10;y0=13;x1=8;y1=6;start=1;tick;start=0;repeat(7) tick;
if(!valid || x!=8 || y!=6) $fatal; tick; if(valid) $fatal;
    x0=2;y0=3;x1=2;y1=3;start=1;tick;start=0;advance=0;repeat(3) tick;
if(valid!==1 || x!==2 || y!==3) $fatal(1,"Single pixel must hold");
advance=1;tick;if(valid!==0) $fatal(1,"Single pixel emitted twice");
    $display("CHECK_OK");
    $finish;
  end
endmodule
