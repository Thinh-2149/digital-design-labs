module circuit(input logic clk, reset, load, enable,
 input logic [3:0] seed, output logic [3:0] state);
 always @(posedge clk) begin
  if (reset) state <= 4'd1;
  else if (load) state <= seed;
  else if (enable) state <= {state[2:0],state[3]^state[2]};
 end
endmodule
