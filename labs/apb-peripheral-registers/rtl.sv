module circuit (
    input wire clk, reset, psel, penable, pwrite,
    input wire [3:0] paddr,
    input wire [7:0] pwdata,
    input wire [1:0] wait_cycles,
    output reg [7:0] prdata,
    output wire pready, pslverr
);
    reg [7:0] reg0,reg1,reg2;
    reg [1:0] remaining;
    wire valid = paddr==0 || paddr==4 || paddr==8;
    assign pready=psel && penable && remaining==0;
    assign pslverr=pready && !valid;
    always @* begin
        case(paddr)
            0: prdata=reg0;
            4: prdata=reg1;
            8: prdata=reg2;
            default: prdata=0;
        endcase
    end
    always @(posedge clk) begin
        if(reset) begin reg0<=0; reg1<=0; reg2<=0; remaining<=0; end
        else if(psel && !penable) remaining<=wait_cycles;
        else if(psel && penable) begin
            if(remaining!=0) remaining<=remaining-1'b1;
            else if(pwrite) begin
                case(paddr)
                    0: reg0<=pwdata;
                    4: reg1<=pwdata;
                    8: reg2<=pwdata;
                    default: ;
                endcase
            end
        end
    end
endmodule
