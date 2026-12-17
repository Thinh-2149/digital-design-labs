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
reg rx=1;
wire valid,error;
wire [7:0] data;
circuit #(.CLOCKS_PER_BIT(8)) dut(.clk(clk),.reset(reset),.send(1'b0),.rx(rx),
  .data_in(8'd0),.tx(),.tx_busy(),.rx_valid(valid),.framing_error(error),.data_out(data));
integer s,cycle,good,bad;
reg [7:0] results[0:7];
task drive(input level,input integer ticks);
  integer j;
  begin
    rx=level;
    for(j=0;j<ticks;j=j+1)begin
      tick();
      if(valid)begin results[good]=data;good=good+1;end
      if(error)bad=bad+1;
      sample_row(s,cycle,rx,dut.rx_state,data,valid,error,good);
      cycle=cycle+1;
    end
  end
endtask
task start_case;
  begin reset=1;rx=1;tick();reset=0;cycle=0;good=0;bad=0;end
endtask
task frame(input [7:0] word,input stop_bit);
 integer i;
 begin drive(0,8);for(i=0;i<8;i=i+1)drive(word[i],8);drive(stop_bit,8);end
endtask
initial begin
 for(s=0;s<3;s=s+1)begin
   start_case(); frame(8'h53,s!=1);
   if(s==1)drive(1,16);
   frame(8'hB2,s!=2); drive(1,20);
   if(good!=(s==0?2:1) || bad!=(s==0?0:1))$fatal(1,"frame accounting");
   if(results[0]!==(s==1?8'hB2:8'h53) || (s==0 && results[1]!==8'hB2))$fatal(1,"frame ordering");
 end
 $display("PASS uart-adjacent-frames: %0d vectors",checks);$finish;
end

endmodule
