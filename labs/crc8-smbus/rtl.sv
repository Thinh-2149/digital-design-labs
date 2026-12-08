module circuit(input logic clk, reset, enable,
 input logic [7:0] data_in, expected_crc,
 output logic [7:0] crc, output logic crc_match);
 function automatic [7:0] update_crc(input [7:0] prior,input [7:0] octet);
  integer i;
  reg [7:0] acc;
  begin
   acc=prior^octet;
   for(i=0;i<8;i=i+1)
    acc={acc[6:0],1'b0} ^ (acc[7] ? 8'h07 : 8'h00);
   update_crc=acc;
  end
 endfunction
 always @(posedge clk) begin
  if(reset) crc<=0;
  else if(enable) crc<=update_crc(crc,data_in);
 end
 assign crc_match=(crc==expected_crc);
endmodule
