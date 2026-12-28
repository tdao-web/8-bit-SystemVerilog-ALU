module alu(
    input logic [7:0] A,
    input logic [7:0] B,
    input logic [2:0] OP,
    output logic [7:0] Y,
    output logic Z,
    output logic N,
  	output logic C,
  	output logic V
);

    always_comb begin
      
      C = 1'b0;
      V = 1'b0;
      
        case(OP)
      
          3'b000: begin
            {C, Y} = A + B;
          V = (A[7] == B[7]) && (Y[7] != A[7]);
          end
            3'b001:begin
              {C, Y} = A - B;
          V = (A[7] != B[7]) && (Y[7] != A[7]);
            end
            3'b010: Y = A & B;
            3'b011: Y = A | B;
            3'b100: Y = A ^ B;
            3'b101: Y = ~A;
            3'b110: begin
              Y = A << 1;
              C = A[7];
            end

            3'b111: begin
              
              Y = A >> 1;
              C = A[0];
            end
      
            default: Y = '0;
      
        endcase
    end

    assign Z = (Y == 8'b00000000);
    assign N = Y[7];

endmodule
