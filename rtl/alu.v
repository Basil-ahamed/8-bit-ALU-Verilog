// 8-bit ALU design
// Code your design here
// Code your design here
module fullsub(input [7:0]w,input [7:0]e,input [2:0]s,output reg [8:0]r);
  integer i;
  reg b;
  always @(*)
    begin
      if(s==3'b111) begin
      b=0;
      for(i=0;i<8;i++) begin
        r[i]=w[i]^e[i]^b;
        b=((~w[i])&e[i])|(e[i]&b)|((~w[i])&b);
      end
	  r[8]=b;
      end
      else begin
        r=9'b0;
      end
    end
endmodule


module fulladder(input [7:0]a,input [7:0]b,input [2:0]s,output reg [8:0]z);
  integer i;
  reg c;
  always @(*)
    begin
      if(s==3'b110) begin
      c=0;
      for(i=0;i<8;i++) begin
        z[i]=a[i]^b[i]^c;
        c=(a[i]&b[i])|(b[i]&c)|(a[i]&c);
      end
      z[8]=c;
      end
      else begin
        z=9'b0;
      end
    end
endmodule

module alu(input [7:0]a,b,input [2:0]s,output reg [8:0]z);
  wire [8:0]w1,w2;
  fulladder q1(.a(a),.b(b),.s(s),.z(w1));
  fullsub s1(.w(a),.e(b),.s(s),.r(w2));
  always @(*)
    begin
      case(s)
        3'b000:z=a&b;//0
        3'b001:z=a|b;//1
        3'b010:z=a^b;//2
        3'b011:z={1'b0,~a};//3
        3'b100:z=a<<1;//4
        3'b101:z=a>>1;//5
        3'b110:z=w1;//6
        3'b111:z=w2;//7
        default:z=9'b0;
      endcase
    end
endmodule
        
                                                
