`timescale 1ns/1ps
module test;
    reg clk = 0, reset = 0, step = 1;
    reg [7:0] rom [0:15];
    wire [3:0] pc, accumulator;
    wire zero, halted;
    wire [7:0] instruction = rom[pc];
    circuit dut(.*);

    integer file, emitted = 0, a, b, sample, branch_taken = 0, branch_fallthrough = 0;
    reg [3:0] expected_pc, expected_acc;
    reg expected_halt;
    reg [7:0] fetched;

    task tick;
        begin #5; clk = 1; #5; clk = 0; end
    endtask
    task restart;
        begin
            reset = 1; tick(); reset = 0;
            expected_pc = 0; expected_acc = 0; expected_halt = 0;
            check_state();
        end
    endtask
    task check_state;
        begin
            if ({pc, accumulator, zero, halted} !==
                {expected_pc, expected_acc, (expected_acc == 0), expected_halt})
                $fatal(1, "CPU state mismatch: pc=%h acc=%h Z=%b halted=%b", pc, accumulator, zero, halted);
        end
    endtask
    task execute(input integer scenario);
        reg [3:0] old_pc, old_acc;
        reg old_halt;
        begin
            old_pc = expected_pc; old_acc = expected_acc; old_halt = expected_halt;
            fetched = rom[old_pc];
            if (!old_halt && step) begin
                case (fetched[7:4])
                    0: begin expected_acc = fetched[3:0]; expected_pc = old_pc + 1; end
                    1: begin expected_acc = old_acc + fetched[3:0]; expected_pc = old_pc + 1; end
                    2: begin expected_acc = old_acc - fetched[3:0]; expected_pc = old_pc + 1; end
                    3: expected_pc = fetched[3:0];
                    4: if (old_acc == 0) begin expected_pc = fetched[3:0]; branch_taken = branch_taken + 1; end
                       else begin expected_pc = old_pc + 1; branch_fallthrough = branch_fallthrough + 1; end
                    default: expected_halt = 1;
                endcase
            end
            tick(); check_state();
            if (scenario >= 0) begin
                if (emitted != 0) $fwrite(file, ",");
                $fwrite(file,"[%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d]",
                    scenario, old_pc, old_acc, old_halt, fetched, step, pc, accumulator, zero, halted);
                emitted = emitted + 1;
            end
        end
    endtask
    task clear_rom;
        integer i;
        begin
            for (i = 0; i < 16; i = i + 1) rom[i] = 8'hf0;
        end
    endtask

    initial begin
        $dumpfile("trace.vcd"); $dumpvars(0,test);
        file = $fopen("vectors.json","w");
        if (!file) $fatal(1,"Cannot open vectors.json");
        $fwrite(file,"[");
        for (a = 0; a < 16; a = a + 1) begin
            for (b = 0; b < 16; b = b + 1) begin
                clear_rom();
                rom[0] = {4'h0,a[3:0]}; rom[1] = {4'h1,b[3:0]};
                rom[2] = {4'h0,a[3:0]}; rom[3] = {4'h2,b[3:0]};
                restart(); repeat (5) execute(-1);
            end
        end
        for (sample = 0; sample < 3; sample = sample + 1) begin
            clear_rom();
            case(sample)
                0: begin rom[0]=8'h0e; rom[1]=8'h15; rom[2]=8'h24; end
                1: begin rom[0]=8'h03; rom[1]=8'h21; rom[2]=8'h45; rom[3]=8'h31; end
                2: begin rom[0]=8'h00; rom[1]=8'h44; rom[2]=8'h07; rom[4]=8'h35; rom[5]=8'h80; end
            endcase
                restart();
            step = 0; execute(sample); step = 1;
            while (!expected_halt) begin
                if (emitted > 64) $fatal(1,"Sample program did not halt");
                execute(sample);
            end
            execute(sample);
        end
        restart(); clear_rom();
        rom[0] = 8'h3f; rom[15] = 8'h07;
        execute(-1); execute(-1);
        if (pc !== 0 || accumulator !== 7) $fatal(1,"PC wrap failed");
        if (branch_taken != 2 || branch_fallthrough != 2) $fatal(1,"Incomplete JZ coverage");
        $fdisplay(file,"]"); $fclose(file);
        $display("PASS: 512 arithmetic cases, 3 sample programs, both JZ outcomes, reset, hold, and PC wrap");
        $finish;
    end
endmodule
