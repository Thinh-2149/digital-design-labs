module test;
    reg clk=0,reset=1,enable=0,load=0,capture_in=0;
    reg [15:0] load_count=0,compare_count=0;
    wire [15:0] count,capture_value;
    wire capture_valid,compare_flag;
    circuit dut(.*);
    always #5 clk=~clk;
    task tick; begin @(posedge clk); #1; end endtask
    initial begin
        $dumpfile("trace.vcd"); $dumpvars(0,test);
        tick; reset=0; load=1; load_count=16'hfffc; tick; load=0; enable=1;
        tick; capture_in=1; tick;
        if(!capture_valid || capture_value!==16'hfffe) $fatal(1,"first capture");
        tick; if(capture_valid) $fatal(1,"edge detection");
        capture_in=0; tick; if(count!==0 || !compare_flag) $fatal(1,"wrap and compare");
        tick; tick; capture_in=1; compare_count=3; tick;
        if(!capture_valid || !compare_flag || capture_value!==3) $fatal(1,"capture and compare");
        enable=0; tick; if(count!==3 || compare_flag || capture_valid) $fatal(1,"hold");
        $display("PASS timer"); $finish;
    end
endmodule
