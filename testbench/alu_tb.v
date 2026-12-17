// 8-bit ALU testbench
module tB_ALU;
  integer i,j,k,p=0,f=0;
  reg [7:0]a,b;
  reg [2:0]s;
  wire [8:0]z;
  reg [8:0]expected;
  alu dut(.a(a),.b(b),.s(s),.z(z));
  initial begin
    for(i=0;i<8;i++)begin
      for(j=0;j<256;j++)begin
        for(k=0;k<256;k++)begin
          s=i;
          a=j;
          b=k;
    	  #2;
          case(s)
               3'b000: expected = {1'b0, (a & b)};

               3'b001: expected = {1'b0, (a | b)};
				
               3'b010: expected = {1'b0, (a ^ b)};

               3'b011: expected = {1'b0, (~a)};
            
               3'b100: expected = ({1'b0, a} << 1);
      
               3'b101: expected = ({1'b0, a} >> 1);

               3'b110: expected = {1'b0, a} + {1'b0, b};

               3'b111: expected = {1'b0, a} - {1'b0, b};

               default: expected = 9'b0;
          endcase
          if(z!==expected)begin
            f=f+1;
            $display("a=%d,b=%d,s=%d,y=%d,expected=%d",a,b,s,z,expected);
          end
          else begin
            p=p+1;
          end
        end
      end
    end
     // Final verification report
        $display("\n========== ALU TEST REPORT ==========");
        $display("Total tests : %0d", p + f);
        $display("Passed      : %0d", p);
        $display("Failed      : %0d", f);

        if (f == 0)
            $display("RESULT: ALL TESTS PASSED!");
        else
            $display("RESULT: TESTING FAILED!");

        $display("=====================================");

        $finish;

    end

endmodule

        
