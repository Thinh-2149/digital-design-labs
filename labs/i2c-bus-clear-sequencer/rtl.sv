module lab(
 input wire clk,
 input wire reset,
 input wire start,
 input wire sda_high,
 input wire scl_high,
 output wire scl_low,
 output wire sda_low,
 output wire busy,
 output reg [3:0] pulses,
 output reg recovered,
 output reg failed
);

localparam IDLE=0, LOW=1, RISE=2, STOP_LOW=3, STOP_HIGH=4;
reg [2:0] state;
always @(posedge clk) begin
 recovered<=0; failed<=0;
 if(reset) begin state<=IDLE; pulses<=0; end
 else case(state)
  IDLE: if(start) begin state<=LOW; pulses<=0; end
  LOW: state<=RISE;
  RISE: if(scl_high) begin
   pulses<=pulses+1'b1;
   if(sda_high) state<=STOP_LOW;
   else if(pulses==8) begin state<=IDLE; failed<=1; end
   else state<=LOW;
  end
  STOP_LOW: state<=STOP_HIGH;
  STOP_HIGH: if(scl_high) begin state<=IDLE; recovered<=1; end
  default: state<=IDLE;
 endcase
end
assign scl_low=state==LOW || state==STOP_LOW;
assign sda_low=state==STOP_LOW || state==STOP_HIGH;
assign busy=state!=IDLE;
endmodule
