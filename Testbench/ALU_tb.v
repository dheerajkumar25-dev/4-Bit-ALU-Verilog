module ALU_tb;

reg [3:0] A,B;
reg [2:0] opcode;

wire [3:0] result;

ALU DUT(A,B,opcode,result);

initial
begin

    $monitor("Time=%0t A=%b B=%b Opcode=%b Result=%b",
              $time,A,B,opcode,result);

    // Addition
    A=4'b0101;
    B=4'b0011;
    opcode=3'b000;

    // Subtraction
    #10 opcode=3'b001;

    // AND
    #10 opcode=3'b010;

    // OR
    #10 opcode=3'b011;

    // XOR
    #10 opcode=3'b100;

    // NOT
    #10 opcode=3'b101;

    #10 $finish;

end

endmodule