`timescale 1ns/1ps
module test;
  reg [3:0] a=0,b=0;
  wire [7:0] product;
  wire [31:0] rows;
  circuit dut(.*);
  integer file, i, j, k, expected;
  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0,test);
    file=$fopen("vectors.json","w");
    if(!file) $fatal(1,"Cannot open vectors.json");
    $fwrite(file,"[");
    for(i=0;i<16;i=i+1) begin
      for(j=0;j<16;j=j+1) begin
        a=i[3:0]; b=j[3:0]; #1;
        expected=i*j;
        if(product!==expected[7:0]) $fatal(1,"Product failed: %0d x %0d",i,j);
        if(i || j) $fwrite(file,",");
        $fwrite(file,"[%0d",product);
        for(k=0;k<4;k=k+1) begin
          expected=((j>>k)&1)*i*(1<<k);
          if(rows[k*8 +: 8]!==expected[7:0]) $fatal(1,"Partial product failed");
          $fwrite(file,",%0d",rows[k*8 +: 8]);
        end
        $fwrite(file,"]");
      end
    end
    $fdisplay(file,"]"); $fclose(file);
    $display("PASS: 256 operand pairs and 1,024 partial product rows"); $finish;
  end
endmodule
