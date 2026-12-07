module circuit(input logic clk, reset, bit_in, output logic [1:0] state,
               output logic match_pulse);
  always @(posedge clk) begin
    if (reset) begin
      state <= 2'd0;
      match_pulse <= 1'b0;
    end else begin
      match_pulse <= 1'b0;
      case (state)
        2'd0: state <= bit_in ? 2'd1 : 2'd0;
        2'd1: state <= bit_in ? 2'd1 : 2'd2;
        2'd2: state <= bit_in ? 2'd3 : 2'd0;
        2'd3: begin
          state <= bit_in ? 2'd1 : 2'd2;
          match_pulse <= bit_in;
        end
        default: state <= 2'd0;
      endcase
    end
  end
endmodule
