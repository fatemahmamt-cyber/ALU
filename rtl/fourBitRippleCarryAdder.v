module fourBitRippleCarryAdder (
    input [3:0] A, B, 
    input Cin,
    output [3:0] S,
    output CarryOut
);

wire [3:0] Ca;

oneBitFullAdder FA1 (A[0], B[0], Cin, S[0], Ca[0]);
oneBitFullAdder FA2 (A[1], B[1], Ca[0], S[1], Ca[1]);
oneBitFullAdder FA3 (A[2], B[2], Ca[1], S[2], Ca[2]);
oneBitFullAdder FA4 (A[3], B[3], Ca[2], S[3], Ca[3]);

assign CarryOut = Ca[3];

endmodule