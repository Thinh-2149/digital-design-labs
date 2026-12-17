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
integer s,phase,address;
initial begin
  for(s=0;s<3;s=s+1)begin
    restart(); address=s==0?1:s==1?3:15;
    for(phase=0;phase<4;phase=phase+1)begin
      psel=phase<3; penable=phase!=0; pwrite=phase==1;
      paddr=phase<3?address[3:0]:0; pwdata=18; #1; tick();
      if(pslverr!==(phase==1||phase==2) || pready!==(phase==1||phase==2))$fatal(1,"decode phase");
      if(prdata!==(phase==3?8'd56:8'd0))$fatal(1,"bad access changed period");
      if(overflow!==0)$fatal(1,"bad access changed sticky status");
      sample_row(s,phase,paddr,pwrite,pready,pslverr,prdata,overflow);
    end
  end
  $display("PASS spi-apb-decode: %0d vectors",checks);$finish;
end

endmodule
