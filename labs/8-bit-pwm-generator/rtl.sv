module circuit(input logic clk, reset, input logic [8:0] duty,
               output logic [7:0] phase, output wire pulse);
  always @(posedge clk) begin
    if (reset) phase <= 8'd0;
    else phase <= phase + 8'd1;
  end
  assign pulse = {1'b0,phase} < duty;
endmodule
