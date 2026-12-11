module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
reg [3:0] pattern, golden, measured;
reg [7:0] cycle;
wire [1:0] response={pattern[3]^pattern[1],pattern[0]&pattern[2]};
wire [1:0] actual=response ^ (cycle==x ? y[1:0] : 2'b0)
                           ^ (cycle==z ? 2'b10 : 2'b0);
always @(posedge clk) begin
  if(reset) begin pattern<=1; golden<=0; measured<=0; cycle<=0; end
  else begin
    pattern<={pattern[2:0],pattern[3]^pattern[2]};
    golden<={golden[2:0],golden[3]^golden[2]} ^ {2'b0,response};
    measured<={measured[2:0],measured[3]^measured[2]} ^ {2'b0,actual};
    cycle<=cycle+1;
  end
end
assign a={4'b0,golden}; assign b={4'b0,measured}; assign c={7'b0,golden!=measured};
endmodule
