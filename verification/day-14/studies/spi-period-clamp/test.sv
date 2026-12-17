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
reg miso=0,psel=0,penable=0,pwrite=0;
reg [3:0] paddr=0;
reg [7:0] pwdata=0;
wire cs_n,sclk,mosi,uart_tx,pready,pslverr,overflow;
wire [7:0] prdata;
circuit dut(.*);
task restart;
  begin reset=1; psel=0; penable=0; tick(); reset=0; end
endtask
integer s,phase,request,expected;
initial begin
  for(s=0;s<3;s=s+1)begin
    restart(); request=s==0?0:s==1?37:255; expected=s==0?18:s==1?37:80;
    for(phase=0;phase<3;phase=phase+1)begin
      paddr=0; pwrite=1; psel=phase<2; penable=phase==1; pwdata=request; #1;
      if(pready!==(phase==1) || pslverr!==0)$fatal(1,"APB handshake");
      tick();
      if(prdata!==(phase==0?8'd56:expected[7:0]))$fatal(1,"period clamp");
      sample_row(s,phase,request,prdata,psel,penable,pready,pslverr);
    end
  end
  $display("PASS spi-period-clamp: %0d vectors",checks);$finish;
end

endmodule
