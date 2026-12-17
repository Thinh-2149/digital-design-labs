`timescale 1ns/1ps
module tb;
integer checks=0;
task sample_row(input integer scene,cycle,a,b,c,d,e,f);
  begin $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scene,cycle,a,b,c,d,e,f);checks=checks+1;end
endtask
initial begin $dumpfile("trace.vcd");$dumpvars(0,tb);end
reg clk=0, reset=0;
task tick;
  begin #4; clk=1; #1; clk=0; #2; end
endtask
reg arm=0,sample_en=0,rising=0;
reg [1:0] channel=0;
reg [3:0] data_in=0,read_index=0;
wire active,triggered,captured;
wire [3:0] read_word;
triggered_logic_analyzer dut(.clk(clk),.rst(reset),.*);
integer s,t,cycle,when_edge,selected;
reg polarity;
reg [3:0] captured_expected[0:63];
function [3:0] pattern(input integer n);
  reg [3:0] value;
  begin value=n[3:0];value[selected]=(n>=when_edge)?polarity:!polarity;pattern=value;end
endfunction
task sample(input enabled,input [3:0] value);
 begin sample_en=enabled;data_in=value;tick();
 sample_row(s,cycle,sample_en,data_in,triggered,captured,16,read_word);
 cycle=cycle+1;end
endtask
task begin_case;
 begin reset=1;arm=0;tick();reset=0;channel=selected;rising=polarity;arm=1;tick();arm=0;cycle=0;end
endtask
task read_all;
 integer i;
 begin for(i=0;i<16;i=i+1)begin
  read_index=i; #1;
  if(read_word!==captured_expected[when_edge-8+i])$fatal(1,"wrong capture at slot %0d",i);
  sample_row(s,cycle,sample_en,data_in,triggered,captured,read_index,read_word);
  cycle=cycle+1;
 end end
endtask
initial begin
 for(s=0;s<3;s=s+1)begin
   selected=3;polarity=1;when_edge=16+s*6;begin_case();
   for(t=0;t<when_edge+8;t=t+1)begin
     if(t%3==0)begin
       sample(0,4'hf);
       if(triggered!==(t>when_edge)||captured)$fatal(1,"gated sample affected capture");
     end
     captured_expected[t]=pattern(t);sample(1,pattern(t));
     if(triggered!==(t>=when_edge)||captured!==(t==when_edge+7))$fatal(1,"trigger window");
   end
   read_all();
 end
 $display("PASS analyzer-ring-window: %0d vectors",checks);$finish;
end

endmodule
