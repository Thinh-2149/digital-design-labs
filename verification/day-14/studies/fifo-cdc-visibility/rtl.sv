module circuit (
    input wire write_clk, read_clk, write_reset, read_reset,
    input wire write_enable, read_enable,
    input wire [7:0] write_data,
    output reg [7:0] read_data,
    output reg read_valid,
    output wire full, empty
);
    reg [7:0] memory [0:7];
    reg [3:0] w_bin, r_bin, w_gray, r_gray;
    (* async_reg = "true" *) reg [3:0] r_gray_meta, r_gray_sync;
    (* async_reg = "true" *) reg [3:0] w_gray_meta, w_gray_sync;
    wire [3:0] next_write = w_bin+4'd1;
    wire [3:0] next_read = r_bin+4'd1;
    assign full = w_gray == {~r_gray_sync[3:2], r_gray_sync[1:0]};
    assign empty = r_gray == w_gray_sync;
    always @(posedge write_clk) begin
        if (write_reset) begin
            w_bin<=0; w_gray<=0; r_gray_meta<=0; r_gray_sync<=0;
        end else begin
            r_gray_meta<=r_gray; r_gray_sync<=r_gray_meta;
            if (write_enable && !full) begin
                memory[w_bin[2:0]]<=write_data;
                w_bin<=next_write; w_gray<=next_write^(next_write>>1);
            end
        end
    end
    always @(posedge read_clk) begin
        if (read_reset) begin
            r_bin<=0; r_gray<=0; w_gray_meta<=0; w_gray_sync<=0;
            read_data<=0; read_valid<=0;
        end else begin
            w_gray_meta<=w_gray; w_gray_sync<=w_gray_meta;
            read_valid<=read_enable && !empty;
            if (read_enable && !empty) begin
                read_data<=memory[r_bin[2:0]];
                r_bin<=next_read; r_gray<=next_read^(next_read>>1);
            end
        end
    end
endmodule
