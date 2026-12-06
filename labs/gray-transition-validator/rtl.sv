module lab (
  input wire [7:0] before_word,
  input wire [7:0] after_word,
  output reg [7:0] changed,
  output reg violation
);
always @* begin changed=before_word^after_word; violation=(changed & (changed-8'd1))!=0; end
endmodule
