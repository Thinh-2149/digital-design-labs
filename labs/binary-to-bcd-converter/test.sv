`timescale 1ns/1ps
module test;
  reg [7:0] binary=0;
  wire [11:0] bcd;
  wire [107:0] stages;
  circuit dut(.*);
  integer file, n, k, prefix;
  reg [11:0] digits;
  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0,test);
    file=$fopen("vectors.json","w");
    if (!file) $fatal(1,"Cannot open vectors.json");
    $fwrite(file,"[");
    for(n=0;n<256;n=n+1) begin
      binary=n[7:0]; #1;
      if(bcd[11:8] !== (n/100) || bcd[7:4] !== ((n/10)%10) ||
         bcd[3:0] !== (n%10)) $fatal(1,"BCD conversion failed: %0d", n);
      if(n) $fwrite(file,",");
      $fwrite(file,"[");
      for(k=0;k<=8;k=k+1) begin
        prefix=n>>(8-k); digits=stages[k*12 +: 12];
        if(digits[11:8] !== (prefix/100) || digits[7:4] !== ((prefix/10)%10)
           || digits[3:0] !== (prefix%10)) $fatal(1,"Stage failed n=%0d stage=%0d",n,k);
        if(k) $fwrite(file,",");
        $fwrite(file,"%0d",digits);
      end
      $fwrite(file,"]");
    end
    $fdisplay(file,"]"); $fclose(file);
    $display("PASS: 256 inputs and 2,304 intermediate stage samples"); $finish;
  end
endmodule
