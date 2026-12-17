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
integer s,t;
initial begin
  for(s=0;s<3;s=s+1)begin
    restart(); miso=1;
    for(t=0;t<300 && !(s==0?dut.spi_busy:s==1?dut.uart_busy:dut.count!=0);t=t+1)tick();
    if(t==300)$fatal(1,"missing reset target");
    sample_row(s,0,reset,cs_n,sclk,dut.uart_busy,dut.count,overflow);
    reset=1; tick();
    if(cs_n!==1 || sclk!==0 || uart_tx!==1 || overflow!==0 || dut.count!==0 || dut.uart_busy!==0)$fatal(1,"functional reset");
    sample_row(s,1,reset,cs_n,sclk,dut.uart_busy,dut.count,overflow);
    reset=0;
    repeat(55)begin tick(); if(!cs_n||dut.uart_busy)$fatal(1,"early activity after reset");end
    tick(); if(cs_n!==0)$fatal(1,"default 56-clock restart");
    sample_row(s,56,reset,cs_n,sclk,dut.uart_busy,dut.count,overflow);
    repeat(17)tick();
    if(!dut.spi_done || dut.spi_byte!==8'hff)$fatal(1,"fresh sample after reset");
    sample_row(s,73,reset,cs_n,sclk,dut.uart_busy,dut.count,overflow);
  end
  $display("PASS spi-reset-restart: %0d vectors",checks);$finish;
end

endmodule
