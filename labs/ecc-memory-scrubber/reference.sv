// Repair collision arbiter
module experiment;
initial begin
  $dumpfile("reference.vcd");
  $dumpvars(0, experiment);
end

reg clk=0;reg user,repair,uncorrectable;reg [7:0] word;
integer i;
always @(posedge clk) if(user) word<=8'ha6; else if(repair&&!uncorrectable) word<=8'h53;
task tick; begin #1;clk=1;#1;clk=0;#1;end endtask
initial begin
for(i=0;i<4;i=i+1) begin word=8'h52;user=i==2;repair=i!=0;uncorrectable=i==3;tick;if(word!==(user?8'ha6:(repair&&!uncorrectable)?8'h53:8'h52)) $fatal;$display("ROW %0d %0d %0d %02h",user,repair,uncorrectable,word);end
$display("CHECK_OK"); $finish; end
endmodule
