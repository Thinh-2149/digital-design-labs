`timescale 1ns/1ps
module tb;
integer checks=0;
task sample_row(input integer scene,cycle,a,b,c,d,e,f);
  begin $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scene,cycle,a,b,c,d,e,f);checks=checks+1;end
endtask
initial begin $dumpfile("trace.vcd");$dumpvars(0,tb);end
reg write_clk=0, read_clk=0,write_reset=0,read_reset=0,write_enable=0,read_enable=0;
reg [7:0] write_data=0;
wire [7:0] read_data;
wire read_valid,full,empty;
circuit dut(.*);
integer s,cycle,t,count;
task w;
 begin #2;write_clk=1;#2;write_clk=0;#1;end
endtask
task r;
 begin #2;read_clk=1;#2;read_clk=0;#1;end
endtask
task row(input domain);
 begin sample_row(s,cycle,domain,dut.w_gray,dut.w_gray_meta,dut.w_gray_sync,empty,read_valid);
 cycle=cycle+1;end
endtask
initial begin
 for(s=0;s<3;s=s+1)begin
   write_reset=1;read_reset=1;write_enable=0;read_enable=0;w();r();
   write_reset=0;read_reset=0;cycle=0;count=s==0?1:s==1?4:8;
   write_enable=1;
   for(t=0;t<count;t=t+1)begin write_data=8'h81+t;w();row(0);end
   write_enable=0;read_enable=1;
   if(!empty || full!==(count==8))$fatal(1,"domain visibility or full");
   r();row(1);if(!empty||read_valid||dut.w_gray_meta!==dut.w_gray)$fatal(1,"first synchronizer stage");
   r();row(1);if(empty||read_valid||dut.w_gray_sync!==dut.w_gray)$fatal(1,"second synchronizer stage");
   for(t=0;t<count;t=t+1)begin
     r();row(1);if(!read_valid || read_data!==8'h81+t)$fatal(1,"read after flag / order");
   end
   r();row(1);if(!empty||read_valid)$fatal(1,"empty after drain");
   if(count==8)begin
     if(!full)$fatal(1,"write full must be conservative");
     w();if(!full)$fatal(1,"read pointer first stage");
     w();if(full)$fatal(1,"read pointer second stage");
     row(0);
   end
 end
 $display("PASS fifo-cdc-visibility: %0d vectors",checks);$finish;
end

endmodule
