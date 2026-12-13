// Multiplier validity
module experiment;
initial begin
  $dumpfile("reference.vcd");
  $dumpvars(0, experiment);
end

reg clk=0,valid; reg [3:0] a,b,ha=0,hb=0;wire [7:0] raw,iso;
integer i;
assign raw=a*b;assign iso=ha*hb;always @(posedge clk)if(valid)begin ha<=a;hb<=b;end
task tick; begin #1;clk=1;#1;clk=0;#1;end endtask
initial begin
for(i=0;i<12;i=i+1)begin valid=i%3==0;a=i*7+3;b=(i*11+5)^(i>>1);tick;if(valid&&iso!==raw) $fatal;$display("ROW %0d %0d %0d %0d",i,valid,raw,iso);end
$display("CHECK_OK"); $finish; end
endmodule
