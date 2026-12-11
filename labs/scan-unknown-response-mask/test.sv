`timescale 1ns/1ps
module tb;
  reg clk=0, reset=0;
  reg [7:0] x=0,y=0,z=0;
  wire [7:0] a,b,c;
  localparam integer COUNT=265;
  reg [48:0] fixture [0:COUNT-1];
  reg restart;
  reg [7:0] want_a,want_b,want_c;
  integer i, scenario=-1, cycle=0;
  lab dut(clk,reset,x,y,z,a,b,c);
  task tick;
    begin #5; clk=1; #5; clk=0; #1; end
  endtask
  initial begin
    $dumpfile("trace.vcd");
    $dumpvars(0,tb);
    $readmemh("fixture.hex",fixture);
    for(i=0;i<COUNT;i=i+1) begin
      {restart,x,y,z,want_a,want_b,want_c}=fixture[i];
      if(restart) begin
        scenario=scenario+1; cycle=0; reset=1; tick(); reset=0;
      end
      tick();
      if ({a,b,c} !== {want_a,want_b,want_c})
        $fatal(1,"row %0d scenario %0d cycle %0d got %h %h %h want %h %h %h",i,scenario,cycle,a,b,c,want_a,want_b,want_c);
      $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,x,y,z,a,b,c);
      cycle=cycle+1;
    end
    $display("PASS scan-unknown-response-mask: %0d vectors",COUNT);
    $finish;
  end
endmodule
