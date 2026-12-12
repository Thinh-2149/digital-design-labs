module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
reg [9:0] integrator, delayed, filtered;
reg [1:0] tick;
reg ready;
wire [9:0] next_i=integrator+{2'b0,x};
always @(posedge clk) begin
  if(reset) begin integrator<=0;delayed<=0;filtered<=0;tick<=0;ready<=0;end
  else begin
    ready<=0;
    if(y[0]) begin
      integrator<=next_i;tick<=tick+1;
      if(tick==3) begin filtered<=next_i-delayed;delayed<=next_i;ready<=1;end
    end
  end
end
assign a=filtered[7:0]; assign b={6'b0,filtered[9:8]}; assign c={7'b0,ready};
endmodule
