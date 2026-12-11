module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
reg [6:0] step;
reg [7:0] memory;
reg [7:0] failures, record_addr, record_op;
wire [2:0] address = step<8 ? step[2:0] : step<40 ? (step-8)/2 :
                     step<72 ? 7-(step-40)/2 : step-72;
wire [2:0] physical_addr = x==2 ? {1'b0,address[1:0]} : address;
wire reading = step>=72 || (step>=8 && !step[0]);
wire expected = step<8 ? 0 : step<24 ? step[0] : step<40 ? !step[0] :
                step<56 ? step[0] : step<72 ? !step[0] : 0;
wire observed = x==1 && address==y[2:0] ? 0 :
                memory[physical_addr] ^ (x==3 && address==y[2:0]);
always @(posedge clk) begin
  if (reset) begin
    step<=0; failures<=0; record_addr<=0; record_op<=0;
  end else if (step<80) begin
    step<=step+1;
    record_addr<={5'b0,address};
    record_op<={4'b0,reading,expected,(reading ? observed : expected),
                reading && (observed != expected)};
    if (!reading) memory[physical_addr]<=expected;
    else if (observed != expected) failures<=failures+1;
  end
end
assign a=record_addr; assign b=record_op; assign c=failures;
endmodule
