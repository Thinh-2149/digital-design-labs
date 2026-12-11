// March address sequencer
module experiment;
initial begin
  $dumpfile("reference.vcd");
  $dumpvars(0, experiment);
end

reg clk=0,rst=1; reg [6:0] k; wire [2:0] addr; wire readop,data; reg [7:0] mem; integer reads;
integer i;
always @(posedge clk) if(rst) k<=0; else if(k<80) k<=k+1; assign addr=k<8?k:(k<40?(k-8)/2%8:(k<72?7-(k-40)/2%8:k-72)); assign readop=(k>=72)||(k>=8 && !k[0]); assign data=k<8?0:k<24?k[0]:k<40?!k[0]:k<56?k[0]:k<72?!k[0]:0;
task tick; begin #1;clk=1;#1;clk=0;#1;end endtask
initial begin
mem=0; reads=0; tick;rst=0;for(i=0;i<80;i=i+1) begin if(readop) begin reads=reads+1; if(mem[addr]!==data) $fatal;end else mem[addr]=data; if(i%8==0||i==79) $display("ROW %0d %0d %0d %0d",k,addr,readop,data);tick;end if(reads!=40||mem!=0) $fatal;
$display("CHECK_OK"); $finish; end
endmodule
