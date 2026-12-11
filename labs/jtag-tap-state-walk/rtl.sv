module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
reg [3:0] state;
reg [3:0] next_state;
reg [3:0] instruction, data;
always @* case(state)
  0: next_state=x[0] ? 0 : 1;
  1: next_state=x[0] ? 2 : 1;
  2: next_state=x[0] ? 9 : 3;
  3: next_state=x[0] ? 5 : 4;
  4: next_state=x[0] ? 5 : 4;
  5: next_state=x[0] ? 8 : 6;
  6: next_state=x[0] ? 7 : 6;
  7: next_state=x[0] ? 8 : 4;
  8: next_state=x[0] ? 2 : 1;
  9: next_state=x[0] ? 0 : 10;
  10: next_state=x[0] ? 12 : 11;
  11: next_state=x[0] ? 12 : 11;
  12: next_state=x[0] ? 15 : 13;
  13: next_state=x[0] ? 14 : 13;
  14: next_state=x[0] ? 15 : 11;
  15: next_state=x[0] ? 2 : 1;
  default: next_state=0;
endcase
always @(posedge clk) begin
  if(reset) begin state<=0; instruction<=1; data<=0; end
  else begin
    state<=next_state;
    case(state)
      3: data<=z[3:0];
      4: data<={y[0],data[3:1]};
      10: instruction<=4'b0001;
      11: instruction<={y[0],instruction[3:1]};
      default: ;
    endcase
  end
end
assign a={4'b0,state}; assign b={4'b0,instruction}; assign c={4'b0,data};
endmodule
