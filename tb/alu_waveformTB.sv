`timescale 1ns/1ps
module tb;
  
  logic [7:0] A,B,Y;
  logic [2:0] OP;
  logic Z,N,C,V;
  
  int total_tests = 0;
  int passed_tests = 0;
  int failed_tests = 0;
  
  alu dut(
    .A(A),
    .B(B),
    .OP(OP),
    .Y(Y),
    .Z(Z),
    .N(N),
    .C(C),
    .V(V)
  );
  
    task automatic check(
      input logic[7:0] test_A,
      input logic[7:0] test_B,
      input logic[2:0] test_OP
      
    );
      logic[7:0] expected_Y;
      logic expected_Z;
      logic expected_N;
      logic expected_C;
      logic expected_V;
      
      int result;
      int signed_result;
      
      expected_C = 1'b0;
      expected_V = 1'b0;
      
      case(test_OP)
        3'b000: begin
 result = int'(test_A) + int'(test_B);
          expected_Y = result % 256;
          expected_C = (result > 255);
          
           signed_result = int'($signed(test_A)) + int'($signed(test_B));
          
          expected_V = (signed_result > 127) || (signed_result < -128);
          
        end
          
          3'b001: begin
           
    result = int'(test_A) - int'(test_B);
            expected_Y = result %256;
            expected_C = (result < 0);
            
            signed_result = int'($signed(test_A)) - int'($signed(test_B));
          
          expected_V = (signed_result > 127) || (signed_result < -128);           
            

        end
        
        3'b010: expected_Y = test_A & test_B;
        
        3'b011: expected_Y = test_A | test_B;
        
        3'b100: expected_Y = test_A ^ test_B;
        
        3'b101: expected_Y = ~test_A;
        
   3'b110: begin
     result = int'(test_A) * 2;
     expected_Y = result % 256;
        expected_C = (result > 255);
        end
        
        3'b111: begin
          expected_Y = int'(test_A) / 2;
        expected_C = int'(test_A) % 2;
                end
        
        default: expected_Y = '0;    
        
      endcase
      
    expected_Z = (expected_Y == 8'b00000000);
          expected_N = expected_Y[7];
      
    A = test_A;
    B = test_B;
    OP = test_OP;
    #10;
      
     total_tests++;
    
      if ((Y!== expected_Y) ||
          (Z !== expected_Z)||
          (N !== expected_N)||
          (C !== expected_C)||
          (V !== expected_V))  begin 
        failed_tests++;
        
        $error("Test failed: A=%d B=%d OP=%b",
      A, B, OP);
      end
      
      else begin
        passed_tests++;
      end
    endtask
    initial begin
      
      $dumpfile("alu.vcd");
      $dumpvars(0,tb);

check(5,3,0);      // Addition
check(255,1,0);    // Addition w/carry
check(127,1,0);    // Signed overflow
check(10,5,1);     // Subtraction
check(3,5,1); // Subtraction w/borrow
check(3,5,2);      // AND
check(3,5,3);      // OR
check(3,5,4);      // XOR
check(3,0,5);      // NOT
check(129,0,6);    // Left shift
check(129,0,7);    // Right shift

    $display("Total tests: %d", total_tests);
    $disp