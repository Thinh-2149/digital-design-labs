
`timescale 1ns/1ps
module tb;
 reg clk=0,reset=0,rx=1;
 wire valid,error;
 wire [7:0] data;
 circuit #(.CLOCKS_PER_BIT(8)) dut(.clk(clk),.reset(reset),.send(1'b0),.rx(rx),
  .data_in(8'd0),.tx(),.tx_busy(),.rx_valid(valid),.framing_error(error),.data_out(data));
 task tick;
   begin #4;clk=1;#4;clk=0;#1; end
 endtask
 integer s,k,d,txbit,good,bad,checks,b;
 reg [7:0] word,expected;
 reg expected_stop;
 function line(input integer time_index);
   integer index_in_frame;
   begin
     index_in_frame=time_index/d;
     line=index_in_frame==0?0:index_in_frame>9?1:index_in_frame==9?(s!=3):word[index_in_frame-1];
   end
 endfunction
 initial begin
   checks=0;
   $dumpfile("trace.vcd");$dumpvars(0,tb);
   for(s=0;s<4;s=s+1) begin
     d=s==0?8:s==1?7:s==2?9:8;
     word=s==3?8'hA6:8'h55;
     for(b=0;b<8;b=b+1)expected[b]=line(12+8*b);
     expected_stop=line(76);
     rx=1;reset=1;tick();reset=0;good=0;bad=0;
     for(k=0;k<96;k=k+1) begin
       rx=line(k);tick();
       if(valid) begin if(data!==expected)$fatal(1,"unexpected decoded byte");good=good+1;end
       if(error)bad=bad+1;
       if(valid!==(k==78 && expected_stop) || error!==(k==78 && !expected_stop))
         $fatal(1,"sample strobe mismatch scenario %0d at %0d",s,k);
       $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",s,k,word,d,rx,data,valid,error);
       checks=checks+1;
     end
     if(good!=expected_stop || bad==expected_stop)$fatal(1,"frame count");
   end
   $display("PASS uart-baud-frame-matrix: %0d vectors",checks);
   $finish;
 end
endmodule
