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
integer s,t,k,edges;
reg [7:0] sent;
initial begin
  for(s=0;s<3;s=s+1)begin
    restart(); sent=s==0?8'hA6:s==1?8'h3C:8'h81;
    for(t=0;t<100 && cs_n;t=t+1)tick();
    if(cs_n!==0 || sclk!==0 || mosi!==0)$fatal(1,"Mode 0 setup");
    edges=0;
    for(k=7;k>=0;k=k-1)begin
      miso=sent[k]; tick(); edges=edges+1;
      if(cs_n!==0 || sclk!==1 || mosi!==0)$fatal(1,"sample edge");
      sample_row(s,16-2*k,sclk,cs_n,miso,mosi,k,dut.spi_done);
      tick();
      if(cs_n!==0 || sclk!==0)$fatal(1,"falling edge");
      sample_row(s,17-2*k,sclk,cs_n,miso,mosi,k,dut.spi_done);
    end
    tick();
    if(edges!=8 || cs_n!==1 || !dut.spi_done || dut.spi_byte!==sent)$fatal(1,"byte order / done");
    sample_row(s,18,sclk,cs_n,miso,mosi,0,dut.spi_done);
    tick(); if(dut.spi_done)$fatal(1,"done must be one cycle");
  end
  $display("PASS spi-mode0-edges: %0d vectors",checks);$finish;
end

endmodule
