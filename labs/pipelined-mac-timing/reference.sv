// Registered MAC
module experiment;
initial begin
  $dumpfile("reference.vcd");
  $dumpvars(0, experiment);
end

reg clk=0,valid,pv=0;reg signed [7:0] a,b;reg signed [15:0] product;reg signed [23:0] base=0,pipe=0,prevbase;
integer i;
always @(posedge clk) begin if(valid)begin base<=base+a*b;product<=a*b;end pv<=valid;if(pv)pipe<=pipe+product;end
task tick; begin #1;clk=1;#1;clk=0;#1;end endtask
initial begin
for(i=0;i<7;i=i+1)begin a=i-3;b=4;valid=(i!=2)&&(i<6);prevbase=base;tick;if(pipe!==prevbase) $fatal;$display("ROW %0d %0d %0d %0d",i,valid,base,pipe);end
$display("CHECK_OK"); $finish; end
endmodule
