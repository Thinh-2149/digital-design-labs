module circuit(input logic clk, reset, enable, up, output logic [3:0] count);
  always @(posedge clk) begin
    if (reset) count <= 4'd0;
    else if (enable) count <= up ? count + 4'd1 : count - 4'd1;
  end
endmodule
