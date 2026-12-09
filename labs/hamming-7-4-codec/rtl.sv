module circuit(input logic [3:0] data_in,input logic [6:0] received,
 output logic [6:0] codeword,corrected,
 output logic [2:0] syndrome,output logic [3:0] decoded);
 assign codeword={data_in[3],data_in[2],data_in[1],
                  data_in[1]^data_in[2]^data_in[3],data_in[0],
                  data_in[0]^data_in[2]^data_in[3],data_in[0]^data_in[1]^data_in[3]};
 assign syndrome={received[3]^received[4]^received[5]^received[6],
                  received[1]^received[2]^received[5]^received[6],
                  received[0]^received[2]^received[4]^received[6]};
 assign corrected=received ^ (syndrome==0 ? 7'b0 : (7'b1<<(syndrome-1)));
 assign decoded={corrected[6],corrected[5],corrected[4],corrected[2]};
endmodule
