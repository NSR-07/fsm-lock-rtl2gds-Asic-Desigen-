module FSM(
    input clk, rst_n, din, 
    output reg unlock
    );
    
    reg [1:0] present_state, next_state;
    
    parameter s0 = 2'b00,
              s1 = 2'b01,
              s2 = 2'b10,
              s3 = 2'b11;
    
    always@(posedge clk)
      begin
        if(!rst_n)
          present_state <= 2'b00;
        else
          present_state <= next_state;
      end
    
    always@(*)
      begin
        case(present_state)
          s0 : if(din)
                 next_state = s1;
               else
                 next_state = s0;
          s1 : if(!din)
                 next_state = s2;
               else
                 next_state = s0;
          s2 : if(din)
                 next_state = s3;
               else
                 next_state = s0;
          s3 : if(din)
                 next_state = s3;
               else
                 next_state = s0;
       default : next_state = s0;                           
        endcase    
      end
    
    always@(posedge clk) begin
      if(!rst_n)
	      unlock <= 1'b0;
      else
	      unlock <= (present_state == s3) && din;
    end

endmodule
