module lab(
 input wire wclk,
 input wire rclk,
 input wire reset,
 input wire src_tick,
 input wire dst_tick,
 input wire fire,
 output reg toggle,
 output wire seen,
 output reg event_out
);

(* async_reg = "true" *) reg [1:0] pipe;
reg last;
assign seen=pipe[1];
always @(posedge wclk)
 if(reset) toggle<=0; else if(fire) toggle<=~toggle;
always @(posedge rclk) begin
 if(reset) begin pipe<=0; last<=0; event_out<=0; end
 else begin pipe<={pipe[0],toggle}; last<=seen; event_out<=seen^last; end
end
endmodule
