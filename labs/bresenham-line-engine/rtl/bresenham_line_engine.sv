module bresenham_line_engine(
  input logic clk, reset, start, advance,
  input logic [3:0] x0,y0,x1,y1,
  output logic [3:0] x,y, output logic valid
);
  logic [3:0] tx,ty; logic signed [6:0] dx,dy,err;
  logic rightward,downward;
  wire signed [7:0] doubled = $signed({err,1'b0});
  wire move_x=doubled>=dy, move_y=doubled<=dx;
  wire signed [6:0] span_x = (x0<x1) ? x1-x0 : x0-x1;
  wire signed [6:0] span_y = (y0<y1) ? y1-y0 : y0-y1;
  always_ff @(posedge clk) begin
    if(reset) begin valid<=0; x<=0; y<=0; end
    else if(start) begin
      x<=x0; y<=y0; tx<=x1; ty<=y1; dx<=span_x; dy<=-span_y;
      err<=span_x-span_y; rightward<=x1>x0; downward<=y1>y0; valid<=1;
    end else if(advance && valid) begin
      if(x==tx && y==ty) valid<=0;
      else begin
        if(move_x) x<=rightward ? x+1 : x-1;
        if(move_y) y<=downward ? y+1 : y-1;
        err<=err+(move_x ? dy : 0)+(move_y ? dx : 0);
      end
    end
  end
endmodule
