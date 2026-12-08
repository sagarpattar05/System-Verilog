// Code your testbench here
// or browse Examples
module srff(input logic clk,rst,s,r,output logic q);
  
  always_ff@(posedge clk )begin
    if(rst)
      q <= 1'b0;
    else begin
      case({s,r})
      	2'b00 : q<=q; 
        2'b01 : q<=1'b0; 
        2'b10 : q<=1'b1; 
        2'b11 : q<=1'bx; 
        default : q<=1'bx;
      endcase
    end
  end
endmodule

module tb();
  logic clk=0,rst,s,r,q;
  
  always #5 clk = ~clk;
  
  srff srf(.clk(clk),.rst(rst),.s(s),.r(r),.q(q));
  
  initial begin
    #1 rst = 1'b1;
    @(posedge clk) rst = 1'b0;
    for(int ii=0;ii<4;ii++)begin
      @(negedge clk)
      {s,r} = ii[1:0];
      @(posedge clk);
      #1 $display("rst = %0b s = %b r = %b q = %b",rst,s,r,q);
    end
    $finish;
  end
endmodule


