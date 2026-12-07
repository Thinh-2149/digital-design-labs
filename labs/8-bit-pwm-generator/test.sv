`timescale 1ns/1ps
module test;
  logic clk=0, reset=0;
  logic [8:0] duty=0;
  wire [7:0] phase;
  wire pulse;
  circuit dut(.*);
  integer file, width, slot, high;
  task tick;
    begin #5; clk=1; #5; clk=0; end
  endtask
  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0,test); $dumpoff;
    file=$fopen("vectors.json","w");
    if (!file) $fatal(1,"Could not open vectors.json");
    $fwrite(file,"[");
    for(width=0; width<=256; width=width+1) begin
      if(width==0 || width==64 || width==128 || width==256) $dumpon;
      reset=1; duty=width[8:0]; tick; reset=0; high=0;
      if(width) $fwrite(file,",");
      $fwrite(file,"\"");
      for(slot=0; slot<256; slot=slot+1) begin
        if(phase !== slot[7:0] || pulse !== (slot<width)) $fatal(1,"duty=%0d phase=%0d",width,slot);
        high=high+pulse;
        $fwrite(file,"%0d",pulse);
        tick;
      end
      if(high!=width || phase!==8'd0) $fatal(1,"Incorrect period");
      $fwrite(file,"\"");
      $dumpoff;
    end
    $fdisplay(file,"]"); $fclose(file);
    $display("PASS: 65,792 phase/duty samples across 257 duty settings"); $finish;
  end
endmodule
