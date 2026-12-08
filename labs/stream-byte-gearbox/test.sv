module tb;
reg clk;
reg reset;
reg in_valid;
reg out_ready;
reg [7:0] byte_in;
wire [1:0] count;
wire out_valid;
wire in_ready;
wire [15:0] word_out;
reg [1:0] expected_count;
reg expected_out_valid;
reg expected_in_ready;
reg [15:0] expected_word_out;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<125; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,in_valid,out_ready,byte_in,expected_count,expected_out_valid,expected_in_ready,expected_word_out);
  if(read_count!=10) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (count !== expected_count) $fatal(1,"scenario %0d cycle %0d count: got %0d expected %0d",scenario,cycle,count,expected_count);
  if (out_valid !== expected_out_valid) $fatal(1,"scenario %0d cycle %0d out_valid: got %0d expected %0d",scenario,cycle,out_valid,expected_out_valid);
  if (in_ready !== expected_in_ready) $fatal(1,"scenario %0d cycle %0d in_ready: got %0d expected %0d",scenario,cycle,in_ready,expected_in_ready);
  if (word_out !== expected_word_out) $fatal(1,"scenario %0d cycle %0d word_out: got %0d expected %0d",scenario,cycle,word_out,expected_word_out);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,in_valid,out_ready,byte_in,count,out_valid,in_ready,word_out);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS stream-byte-gearbox: %0d vectors",consumed);
 $finish;
end
endmodule
