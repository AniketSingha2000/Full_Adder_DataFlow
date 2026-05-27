// Code your testbench here
// or browse Examples
module fa_tb;
  reg a, b, c;
  wire sum, carry;
  
  full_adder dut(.a(a), .b(b), .c(c), .sum(sum), .carry(carry));
  
  initial begin
     a = 1'b1; b = 1'b0; c = 1'b1;
    #10 a = 1'b0; b = 1'b0; c = 1'b1;
    #10 a = 1'b0; b = 1'b0; c = 1'b1;
    #10 a = 1'b1; b = 1'b1; c = 1'b1;
    #10 a = 1'b1; b = 1'b1; c = 1'b1;
    #10 a = 1'b0; b = 1'b1; c = 1'b1;
    #10 a = 1'b0; b = 1'b0; c = 1'b0;
  end
  
  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, fa_tb);
  end
endmodule
    
  