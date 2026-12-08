module tb;
reg clk;
reg reset;
reg in_valid;
reg out_ready;
reg [7:0] in_data;
wire in_ready;
wire out_valid;
wire [7:0] out_data;
wire [3:0] stall_run;
wire accepted;
wire emitted;
reg expected_in_ready;
reg expected_out_valid;
reg [7:0] expected_out_data;
reg [3:0] expected_stall_run;
reg expected_accepted;
reg expected_emitted;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<42; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,in_valid,out_ready,in_data,expected_in_ready,expected_out_valid,expected_out_data,expected_stall_run,expected_accepted,expected_emitted);
  if(read_count!=12) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (in_ready !== expected_in_ready) $fatal(1,"scenario %0d cycle %0d in_ready: got %0d expected %0d",scenario,cycle,in_ready,expected_in_ready);
  if (out_valid !== expected_out_valid) $fatal(1,"scenario %0d cycle %0d out_valid: got %0d expected %0d",scenario,cycle,out_valid,expected_out_valid);
  if (out_data !== expected_out_data) $fatal(1,"scenario %0d cycle %0d out_data: got %0d expected %0d",scenario,cycle,out_data,expected_out_data);
  if (stall_run !== expected_stall_run) $fatal(1,"scenario %0d cycle %0d stall_run: got %0d expected %0d",scenario,cycle,stall_run,expected_stall_run);
  if (accepted !== expected_accepted) $fatal(1,"scenario %0d cycle %0d accepted: got %0d expected %0d",scenario,cycle,accepted,expected_accepted);
  if (emitted !== expected_emitted) $fatal(1,"scenario %0d cycle %0d emitted: got %0d expected %0d",scenario,cycle,emitted,expected_emitted);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,in_valid,out_ready,in_data,in_ready,out_valid,out_data,stall_run,accepted,emitted);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS ready-valid-stall-observer: %0d vectors",consumed);
 $finish;
end
endmodule
