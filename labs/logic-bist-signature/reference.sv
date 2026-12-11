// MISR alias
module experiment;
initial begin
  $dumpfile("reference.vcd");
  $dumpvars(0, experiment);
end

reg clk=0,rst=1;reg [1:0] ra,rb;reg [3:0] a,b,p;wire [1:0] resp;
integer i;
assign resp={p[3]^p[1],p[0]&p[2]};always @(posedge clk) if(rst) begin a<=0;b<=0;p<=1;end else begin a<={a[2:0],a[3]^a[2]}^ra;b<={b[2:0],b[3]^b[2]}^rb;p<={p[2:0],p[3]^p[2]};end
task tick; begin #1;clk=1;#1;clk=0;#1;end endtask
initial begin
tick;rst=0;for(i=0;i<8;i=i+1)begin ra=resp;rb=ra^(i==6?1:i==7?2:0);tick;$display("ROW %0d %0d %0d %01h %01h",i,ra,rb,a,b);if(i==6&&a===b) $fatal;end if(a!==b) $fatal;
$display("CHECK_OK"); $finish; end
endmodule
