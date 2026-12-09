module lab(
 input wire clk,
 input wire reset,
 input wire promote,
 input wire reader_busy,
 output reg read_bank,
 output wire write_bank,
 output reg switched
);

always @(posedge clk) begin
 switched<=0;
 if(reset) read_bank<=0;
 else if(promote && !reader_busy) begin read_bank<=~read_bank; switched<=1; end
end
assign write_bank=~read_bank;
endmodule
