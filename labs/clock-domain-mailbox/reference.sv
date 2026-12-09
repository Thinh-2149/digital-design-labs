// Toggle handshake
module experiment;
initial begin
  $dumpfile("reference.vcd");
  $dumpvars(0, experiment);
end

reg clk=0,dc=0,rst=1,offer=0,req=0,ack=0;reg [1:0] ds=0,ss=0;reg [7:0] data=0,held,got;integer n=0;
integer i;
always #3 clk=~clk;always #5 dc=~dc;always @(posedge clk) begin ss<={ss[0],ack};if(!rst&&offer&&req==ss[1])begin req<=~req;held<=data;end end always @(posedge dc) begin ds<={ds[0],req};if(ds[1]!=ack)begin got<=held;ack<=ds[1];n<=n+1;end end
task tick; begin #1;clk=1;#1;clk=0;#1;end endtask
initial begin
#11;rst=0;data=8'h31;offer=1;#6;offer=0; for(i=0;i<8;i=i+1)begin #6;$display("ROW %0d %0d %0d %0d",i,req,ack,n);end if(n!=1||got!=49) $fatal;
$display("CHECK_OK"); $finish; end
endmodule
