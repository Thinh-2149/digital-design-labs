module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
wire [7:0] delta=x^y;
wire [3:0] total={3'b0,delta[0]}+{3'b0,delta[1]}+{3'b0,delta[2]}+{3'b0,delta[3]}
                +{3'b0,delta[4]}+{3'b0,delta[5]}+{3'b0,delta[6]}+{3'b0,delta[7]};
assign a={4'b0,total}; assign b={7'b0,total>z}; assign c=delta;
endmodule
