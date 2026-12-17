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
reg push=0,pop=0;
reg [7:0] data_in=0;
wire [7:0] data_out;
wire read_valid,empty,full;
wire [3:0] count;
circuit dut(.*);
integer s,t,a,head,tail,cycle;
reg [7:0] expected[0:63];
task transfer(input do_push,input do_pop,input [7:0] word);
  reg take,put;
  begin
    push=do_push;pop=do_pop;data_in=word;
    take=do_pop && tail>head;put=do_push && (tail-head<8||take);
    tick();
    if(read_valid!==take)$fatal(1,"read-valid");
    if(take)begin if(data_out!==expected[head])$fatal(1,"FIFO ordering");head=head+1;end
    if(put)begin expected[tail]=word;tail=tail+1;end
    if(count!==(tail-head) || full!==(tail-head==8) || empty!==(tail==head))$fatal(1,"flags / count");
    sample_row(s,cycle,push,pop,count,dut.read_pointer,dut.write_pointer,data_out);
    cycle=cycle+1;
  end
endtask
initial begin
  for(s=0;s<3;s=s+1)begin
    reset=1;tick();reset=0;head=0;tail=0;cycle=0;
    a=s==0?8:s==1?5:0;
    for(t=0;t<a;t=t+1)transfer(1,0,t);
    for(t=0;t<11;t=t+1)transfer(1,1,40+t);
    for(t=0;t<10;t=t+1)transfer(0,1,0);
    if(!empty)$fatal(1,"drain");
  end
  $display("PASS fifo-full-exchange: %0d vectors",checks);$finish;
end

endmodule
