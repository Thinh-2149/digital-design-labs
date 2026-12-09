module test;
    reg write_clk=0,read_clk=0,write_reset=1,read_reset=1,write_enable=0,read_enable=0;
    reg [7:0] write_data=0;
    wire [7:0] read_data;
    wire read_valid,full,empty;
    circuit dut(.*);
    always #3 write_clk=~write_clk;
    always #7 read_clk=~read_clk;
    integer sent=0, received=0;
    reg saw_full=0, saw_empty=0;
    always @(posedge write_clk) if (!write_reset && write_enable) begin
        if(full) saw_full=1;
        else sent=sent+1;
    end
    always @(negedge write_clk) begin
        write_data=sent[7:0];
        write_enable=!write_reset && sent<80;
    end
    always @(negedge read_clk) if(!read_reset) begin
        if(empty) saw_empty=1;
        if(read_valid) begin
            if(read_data!==received[7:0]) $fatal(1,"FIFO order at %0d",received);
            received=received+1;
        end
    end
    initial begin
        $dumpfile("trace.vcd"); $dumpvars(0,test);
        #20; write_reset=0; read_reset=0;
        #150; read_enable=1;
        #1600;
        if(sent!=80 || received!=80 || !saw_full || !saw_empty || !empty) $fatal(1,"FIFO coverage");
        $display("PASS 80 ordered bytes crossing clock domains"); $finish;
    end
endmodule
