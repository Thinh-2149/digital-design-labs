module tb;
reg clk;
reg reset;
reg start;
reg miso;
reg [7:0] tx_data;
wire cs_n;
wire sclk;
wire mosi;
wire busy;
wire done;
wire [7:0] rx_data;
wire base_cs_n;
wire base_sclk;
wire base_done;
reg expected_cs_n;
reg expected_sclk;
reg expected_mosi;
reg expected_busy;
reg expected_done;
reg [7:0] expected_rx_data;
reg expected_base_cs_n;
reg expected_base_sclk;
reg expected_base_done;
integer scenario, cycle, fixture, consumed, read_count;
lab dut(.*);
initial begin
 $dumpfile("trace.vcd"); $dumpvars(0,tb);
 fixture=$fopen("fixture.hex","r");
 if(fixture==0) $fatal(1,"Missing fixture.hex");
 clk=0; consumed=0;
 for(integer sample=0; sample<123; sample=sample+1) begin
  read_count=$fscanf(fixture,"%h %h %h %h %h %h %h %h %h %h %h %h %h %h %h",scenario,cycle,reset,start,miso,tx_data,expected_cs_n,expected_sclk,expected_mosi,expected_busy,expected_done,expected_rx_data,expected_base_cs_n,expected_base_sclk,expected_base_done);
  if(read_count!=15) $fatal(1,"Truncated fixture at %0d",sample);
  #2; clk=1; #2; clk=0; #1;
  if (cs_n !== expected_cs_n) $fatal(1,"scenario %0d cycle %0d cs_n: got %0d expected %0d",scenario,cycle,cs_n,expected_cs_n);
  if (sclk !== expected_sclk) $fatal(1,"scenario %0d cycle %0d sclk: got %0d expected %0d",scenario,cycle,sclk,expected_sclk);
  if (mosi !== expected_mosi) $fatal(1,"scenario %0d cycle %0d mosi: got %0d expected %0d",scenario,cycle,mosi,expected_mosi);
  if (busy !== expected_busy) $fatal(1,"scenario %0d cycle %0d busy: got %0d expected %0d",scenario,cycle,busy,expected_busy);
  if (done !== expected_done) $fatal(1,"scenario %0d cycle %0d done: got %0d expected %0d",scenario,cycle,done,expected_done);
  if (rx_data !== expected_rx_data) $fatal(1,"scenario %0d cycle %0d rx_data: got %0d expected %0d",scenario,cycle,rx_data,expected_rx_data);
  if (base_cs_n !== expected_base_cs_n) $fatal(1,"scenario %0d cycle %0d base_cs_n: got %0d expected %0d",scenario,cycle,base_cs_n,expected_base_cs_n);
  if (base_sclk !== expected_base_sclk) $fatal(1,"scenario %0d cycle %0d base_sclk: got %0d expected %0d",scenario,cycle,base_sclk,expected_base_sclk);
  if (base_done !== expected_base_done) $fatal(1,"scenario %0d cycle %0d base_done: got %0d expected %0d",scenario,cycle,base_done,expected_base_done);
  $display("ROW %0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",scenario,cycle,reset,start,miso,tx_data,cs_n,sclk,mosi,busy,done,rx_data,base_cs_n,base_sclk,base_done);
  consumed=consumed+1;
 end
 $fclose(fixture);
 $display("PASS spi-mode0-timing-divider: %0d vectors",consumed);
 $finish;
end
endmodule
