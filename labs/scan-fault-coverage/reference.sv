// Fault matrix
module experiment;
initial begin
  $dumpfile("reference.vcd");
  $dumpvars(0, experiment);
end

reg clk=0; reg [2:0] v; reg [2:0] f; wire x,y,z,bad; integer j;
integer i;
assign x=v[2]&v[1]; assign y=v[1]^v[0]; assign z=x|y; assign bad=f<2?(f[0]|y):f<4?(x|f[0]):f[0];
task tick; begin #1;clk=1;#1;clk=0;#1;end endtask
initial begin
for(i=0;i<8;i=i+1) begin v=i; for(j=0;j<6;j=j+1) begin f=j; #1; if(j==0) $display("ROW %03b %0d %0d %0d",v,z,bad,z!=bad); if(j==0&&v==7&&bad===z) $fatal; end end
$display("CHECK_OK"); $finish; end
endmodule
