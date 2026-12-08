module test;
    reg clk=0, reset=1, psel=0, penable=0, pwrite=0;
    reg [3:0] paddr=0;
    reg [7:0] pwdata=0;
    reg [1:0] wait_cycles=0;
    wire [7:0] prdata;
    wire pready,pslverr;
    circuit dut(.*);
    always #5 clk=~clk;
    task tick; begin @(posedge clk); #1; end endtask
    task transact(input [3:0] addr,input writing,input [7:0] value,input [1:0] waits,input bad);
        integer left;
        begin
            psel=1; penable=0; pwrite=writing; paddr=addr; pwdata=value; wait_cycles=waits;
            tick; penable=1; #1;
            for(left=waits;left>0;left=left-1) begin
                if(pready || pslverr) $fatal(1,"early completion"); tick;
            end
            if(!pready || pslverr!==bad || (!writing && prdata!==value)) $fatal(1,"invalid completion");
            tick; psel=0; penable=0;
        end
    endtask
    initial begin
        $dumpfile("trace.vcd"); $dumpvars(0,test);
        tick; reset=0;
        transact(0,1,165,0,0); transact(0,0,165,0,0);
        transact(4,1,42,3,0); transact(4,0,42,1,0);
        transact(8,1,99,2,0); transact(8,0,99,0,0);
        transact(12,1,255,0,1); transact(0,0,165,0,0);
        $display("PASS APB"); $finish;
    end
endmodule
