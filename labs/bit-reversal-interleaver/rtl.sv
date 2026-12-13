module lab(input wire clk,reset,input wire [7:0] x,y,z,output wire [7:0] a,b,c);
wire [15:0] data={x,y};
wire [15:0] reordered;
genvar j;
generate for(j=0;j<16;j=j+1) begin: permute
 localparam integer TARGET=((j&1)<<3)|((j&2)<<1)|((j&4)>>1)|((j&8)>>3);
 assign reordered[TARGET]=data[j];
end endgenerate
assign a=reordered[15:8];
assign b=reordered[7:0];
assign c={7'b0,data==reordered};
endmodule
