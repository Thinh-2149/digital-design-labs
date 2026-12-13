
`timescale 1ns/1ps
module tb;
 reg clk=0,reset=0,send=0;
 reg [7:0] data_in=0;
 wire [2:0] tx,busy;
 genvar g;
 generate for(g=0;g<3;g=g+1) begin: rate
   circuit #(.CLOCKS_PER_BIT(4<<g)) dut(.clk(clk),.reset(reset),.send(send),.rx(1'b1),
   .data_in(data_in),.tx(tx[g]),.tx_busy(busy[g]),.rx_valid(),.framing_error(),.data_out());
 end endgenerate
 task tick;
   begin #4;clk=1;#4;clk=0;#1; end
 endtask
 integer s,k,span,idx,checks;
 reg wanted;
 initial begin
   checks=0;
   $dumpfile("trace.vcd");$dumpvars(0,tb);
   for(s=0;s<3;s=s+1) begin
     reset=1;tick();reset=0;
     data_in=8'h55;
     span=4<<s;
     for(k=0;k<=10*span;k=k+1) begin
       send=(k==0);tick();
       idx=k/span;
       wanted=idx==0?0:idx>=9?1:data_in[idx-1];
       if(tx[s]!==wanted || busy[s] !== (k<10*span))$fatal(1,"TX bit width");
       $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",s,k,data_in,span,send,tx[s],busy[s],idx);
       checks=checks+1;
     end
   end
   $display("PASS uart-55-bit-clock: %0d vectors",checks);
   $finish;
 end
endmodule
