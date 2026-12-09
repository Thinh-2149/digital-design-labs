`timescale 1ns/1ps
module tb;
reg wclk;
reg rclk;
reg reset;
reg src_tick;
reg dst_tick;
reg offer;
reg take;
reg [7:0] payload;
wire req;
wire ack;
wire busy;
wire sent;
wire received;
wire [7:0] value_out;
reg expected_req;
reg expected_ack;
reg expected_busy;
reg expected_sent;
reg expected_received;
reg [7:0] expected_value_out;
integer scenario, cycle, fixture, fields_read;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture");
 wclk=0; rclk=0;
 for(integer sample=0;sample<441;sample=sample+1) begin
  fields_read=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,src_tick,dst_tick,offer,take,payload,expected_req,expected_ack,expected_busy,expected_sent,expected_received,expected_value_out);
  if(fields_read!=14) $fatal(1,"Fixture parse at sample %0d",sample);
  #1; wclk=src_tick; #1; wclk=0; rclk=dst_tick; #1; rclk=0; #1;
  if (req !== expected_req) $fatal(1,"case %0d cycle %0d req got %0d expected %0d",scenario,cycle,req,expected_req);
  if (ack !== expected_ack) $fatal(1,"case %0d cycle %0d ack got %0d expected %0d",scenario,cycle,ack,expected_ack);
  if (busy !== expected_busy) $fatal(1,"case %0d cycle %0d busy got %0d expected %0d",scenario,cycle,busy,expected_busy);
  if (sent !== expected_sent) $fatal(1,"case %0d cycle %0d sent got %0d expected %0d",scenario,cycle,sent,expected_sent);
  if (received !== expected_received) $fatal(1,"case %0d cycle %0d received got %0d expected %0d",scenario,cycle,received,expected_received);
  if (value_out !== expected_value_out) $fatal(1,"case %0d cycle %0d value_out got %0d expected %0d",scenario,cycle,value_out,expected_value_out);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,src_tick,dst_tick,offer,take,payload,req,ack,busy,sent,received,value_out);
 end
 $fclose(fixture);
 $display("PASS cdc-mailbox-backpressure: 441 vectors");
 $finish;
end
endmodule
