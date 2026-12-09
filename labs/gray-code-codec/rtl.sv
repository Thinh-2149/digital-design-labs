module circuit(input logic [3:0] binary_in, gray_in,
 output logic [3:0] gray_out, binary_out);
 assign gray_out = binary_in ^ (binary_in >> 1);
 assign binary_out[3] = gray_in[3];
 assign binary_out[2] = binary_out[3] ^ gray_in[2];
 assign binary_out[1] = binary_out[2] ^ gray_in[1];
 assign binary_out[0] = binary_out[1] ^ gray_in[0];
endmodule
