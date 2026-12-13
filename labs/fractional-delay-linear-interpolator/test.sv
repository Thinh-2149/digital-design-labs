
`timescale 1ns/1ps
module tb;
 reg clk=0,reset=0;
 reg [7:0] x=0,y=0,z=0;
 wire [7:0] a,b,c;
 reg [48:0] fixture [0:304-1];
 reg [7:0] ea,eb,ec;
 reg first;
 integer i,case_id=-1,v;
 lab dut(clk,reset,x,y,z,a,b,c);
 task tick;
 begin #4;clk=1;#4;clk=0;#1;end
 endtask
 initial begin
   $dumpfile("trace.vcd");$dumpvars(0,tb);
   $readmemh("fixture.hex",fixture);
   for(i=0;i<304;i=i+1)begin
     {first,x,y,z,ea,eb,ec}=fixture[i];
     if(first)begin case_id=case_id+1;v=0;reset=1;tick();reset=0;end
     tick();
     if({a,b,c}!=={ea,eb,ec})$fatal(1,"scenario %0d vector %0d got %h %h %h wanted %h %h %h",case_id,v,a,b,c,ea,eb,ec);
     $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",case_id,v,x,y,z,a,b,c);
     v=v+1;
   end
   $display("PASS fractional-delay-linear-interpolator: 304 vectors");
   $finish;
 end
endmodule
