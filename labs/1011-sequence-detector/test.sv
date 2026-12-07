`timescale 1ns/1ps
module test;
  logic clk=0, reset=0, bit_in=0;
  wire [1:0] state;
  wire match_pulse;
  circuit dut(.*);
  integer file, stream, pos, history, start, symbol, expected_state, observed;
  task tick;
    begin #5; clk=1; #5; clk=0; end
  endtask
  task clear_state;
    begin
      reset=1; bit_in=1; tick; reset=0;
      if(state!==2'd0 || match_pulse!==1'b0) $fatal(1,"Reset failed");
    end
  endtask
  task feed(input logic value);
    begin bit_in=value; tick; end
  endtask
  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0,test);
    clear_state; observed=0;
    for(pos=6; pos>=0; pos=pos-1) begin
      feed(((7'b1011011 >> pos) & 7'b1) != 0);
      if (match_pulse !== (pos==3 || pos==0)) $fatal(1,"Overlap failed");
      observed=observed+match_pulse;
    end
    if(observed!=2) $fatal(1,"Expected two matches");
    clear_state; feed(1); feed(0); feed(1); clear_state; feed(1);
    if(match_pulse!==1'b0 || state!==2'd1) $fatal(1,"Mid-stream reset failed");
    $dumpoff;
    for(stream=0; stream<256; stream=stream+1) begin
      clear_state; history=0;
      for(pos=7; pos>=0; pos=pos-1) begin
        feed(stream[pos]);
        history=((history<<1) | stream[pos]) & 15;
        if((history & 7)==5) expected_state=3;
        else if((history & 3)==2) expected_state=2;
        else if(history & 1) expected_state=1;
        else expected_state=0;
        if(state!==expected_state[1:0] || match_pulse!==(history==11))
          $fatal(1,"Bad state or match stream=%0d bit=%0d",stream,pos);
      end
    end
    file=$fopen("vectors.json","w");
    if (!file) $fatal(1,"Could not open vectors.json");
    $fwrite(file,"[");
    for(start=0; start<4; start=start+1) begin
      for(symbol=0; symbol<2; symbol=symbol+1) begin
        clear_state;
        if(start>=1) feed(1);
        if(start>=2) feed(0);
        if(start>=3) feed(1);
        if(state!==start[1:0]) $fatal(1,"Unable to seed state");
        feed(symbol[0]);
        if(start || symbol) $fwrite(file,",");
        $fwrite(file,"[%0d,%0d]",state,match_pulse);
      end
    end
    $fdisplay(file,"]"); $fclose(file);
    $display("PASS: 256 exhaustive streams, overlap and synchronous reset"); $finish;
  end
endmodule
