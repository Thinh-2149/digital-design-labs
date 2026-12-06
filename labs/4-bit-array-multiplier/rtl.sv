module circuit(input wire [3:0] a, b, output wire [7:0] product,
               output wire [31:0] rows);
  wire [7:0] partial [0:3];
  wire [7:0] sums [0:3];
  assign sums[0] = partial[0];
  generate
    for(genvar r=0;r<4;r=r+1) begin : make_rows
      assign partial[r] = {4'b0,(a & {4{b[r]}})} << r;
      assign rows[r*8 +: 8] = partial[r];
    end
    for(genvar r=1;r<4;r=r+1) begin : add_rows
      wire [8:0] carry;
      assign carry[0]=1'b0;
      for(genvar c=0;c<8;c=c+1) begin : full_adder
        wire propagate;
        assign propagate = sums[r-1][c] ^ partial[r][c];
        assign sums[r][c] = propagate ^ carry[c];
        assign carry[c+1] = (sums[r-1][c] & partial[r][c]) | (propagate & carry[c]);
      end
    end
  endgenerate
  assign product = sums[3];
endmodule
