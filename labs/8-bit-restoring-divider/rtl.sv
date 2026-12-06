module circuit(input logic clk,reset,start,
 input logic [7:0] dividend,divisor,
 output logic [7:0] quotient,remainder,
 output logic busy,done,divide_by_zero);
 logic [7:0] numerator,denominator;
 logic [3:0] left;
 wire [8:0] trial={remainder,numerator[7]};
 wire fits=trial>={1'b0,denominator};
 wire [8:0] reduced=trial-{1'b0,denominator};
 always @(posedge clk) begin
  if(reset) begin quotient<=0;remainder<=0;busy<=0;done<=0;divide_by_zero<=0;
    numerator<=0;denominator<=0;left<=0;end
  else begin
   done<=0;
   if(start&&!busy) begin
    quotient<=0;remainder<=0;divide_by_zero<=(divisor==0);
    numerator<=dividend;denominator<=divisor;left<=8;
    busy<=(divisor!=0);done<=(divisor==0);
   end else if(busy) begin
    numerator<={numerator[6:0],1'b0};
    quotient<={quotient[6:0],fits};remainder<=fits?reduced[7:0]:trial[7:0];
    left<=left-1'b1;
    if(left==1) begin busy<=0;done<=1;end
   end
  end
 end
endmodule
