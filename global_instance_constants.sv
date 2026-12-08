class data;
  //const int a=5;//global const
  const int a;

 function new(int x);
   a = x;
 endfunction

  function void display();
    $display("a=%0d", a);
  endfunction
endclass

module tb;
  data t1;

  initial begin
    t1 = new(5);

    $display("Before = %0d", t1.a);

    t1.a = 2;   // SHOULD BE AN ERROR

    $display("After = %0d", t1.a);
  end
endmodule
