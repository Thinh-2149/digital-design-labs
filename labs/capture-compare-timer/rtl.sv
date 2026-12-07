module circuit (
    input wire clk, reset, enable, load, capture_in,
    input wire [15:0] load_count, compare_count,
    output reg [15:0] count, capture_value,
    output reg capture_valid, compare_flag
);
    reg prior_capture;
    wire [15:0] next_count = count + 16'd1;
    always @(posedge clk) begin
        if (reset) begin
            count<=0; capture_value<=0; capture_valid<=0; compare_flag<=0; prior_capture<=0;
        end else begin
            prior_capture<=capture_in;
            capture_valid<=0;
            compare_flag<=0;
            if(load) count<=load_count;
            else if(enable) begin
                count<=next_count;
                compare_flag<=next_count==compare_count;
                if(capture_in && !prior_capture) begin
                    capture_value<=next_count; capture_valid<=1;
                end
            end
        end
    end
endmodule
