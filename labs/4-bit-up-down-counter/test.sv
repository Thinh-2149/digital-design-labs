`timescale 1ns/1ps
module test;
  logic clk=0, reset=0, enable=0, up=0;
  wire [3:0] count;
  circuit dut(.*);
  integer file, start, flags, step, expected;
  task tick;
    begin #5; clk=1; #5; clk=0; end
  endtask
  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0,test);
    file=$fopen("vectors.json","w");
    if (!file) $fatal(1,"Could not open vectors.json");
    $fwrite(file,"[");
    for(start=0; start<16; start=start+1) begin
      for(flags=0; flags<8; flags=flags+1) begin
        reset=1; enable=0; tick;
        reset=0; enable=1; up=1;
        for(step=0; step<start; step=step+1) tick;
        if(count !== start[3:0]) $fatal(1,"Failed to seed state %0d",start);
        {reset,enable,up}=flags[2:0];
        expected=reset ? 0 : enable ? (start + (up ? 1 : 15)) % 16 : start;
        tick;
        if(count !== expected[3:0]) $fatal(1,"state=%0d control=%0d got=%0d expected=%0d",start,flags,count,expected);
        if(start || flags) $fwrite(file,",");
        $fwrite(file,"%0d",count);
      end
    end
    $fdisplay(file,"]"); $fclose(file);
    $display("PASS: 128 state/control combinations"); $finish;
  end
endmodule
