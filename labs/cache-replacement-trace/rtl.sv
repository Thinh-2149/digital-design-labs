module lab(
 input wire clk,
 input wire reset,
 input wire request,
 input wire [7:0] address,
 input wire mem_enable,
 output wire ready,
 output wire response,
 output wire hit,
 output wire [7:0] data,
 output wire mem_req,
 output wire [7:0] mem_addr,
 output wire [7:0] cold,
 output wire [7:0] conflict,
 output wire [7:0] hits
);

reg [3:0] seen;
reg [1:0] active_index;
wire [7:0] backing = mem_addr ^ 8'hA5;
circuit baseline(.clk(clk),.reset(reset),.request(request),.address(address),.ready(ready),
 .response(response),.hit(hit),.data(data),.memory_request(mem_req),.memory_address(mem_addr),
 .memory_valid(mem_enable),.memory_data(backing));
reg accepted,was_seen;
always @(posedge clk) begin
 if(reset) begin seen<=0; active_index<=0; accepted<=0;was_seen<=0; end
 else begin
  accepted<=request && ready;
  if(request && ready) begin active_index<=address[3:2]; was_seen<=seen[address[3:2]] || (response && !hit && active_index==address[3:2]); end
  if(response && !hit) seen[active_index]<=1;
 end
end
reg [7:0] total_cold,total_conflict,total_hit;
always @(posedge clk) begin
 if(reset) begin total_cold<=0;total_conflict<=0;total_hit<=0; end
 else begin
  if(accepted && mem_req && !was_seen) total_cold<=total_cold+1'b1;
  if(accepted && mem_req && was_seen) total_conflict<=total_conflict+1'b1;
  if(hit) total_hit<=total_hit+1'b1;
 end
end
assign cold=total_cold+{7'b0,accepted && mem_req && !was_seen};
assign conflict=total_conflict+{7'b0,accepted && mem_req && was_seen};
assign hits=total_hit+{7'b0,hit};
endmodule
