module circuit(input wire [7:0] binary, output reg [11:0] bcd,
               output reg [107:0] stages);
  reg [11:0] digits;
  integer step, digit;
  always_comb begin
    digits = 0;
    stages = 0;
    for (step=0; step<8; step=step+1) begin
      for (digit=0; digit<3; digit=digit+1)
        if (digits[digit*4 +: 4] >= 4'd5)
          digits[digit*4 +: 4] = digits[digit*4 +: 4] + 4'd3;
      digits = {digits[10:0],binary[7-step]};
      stages[(step+1)*12 +: 12] = digits;
    end
    bcd = digits;
  end
endmodule
