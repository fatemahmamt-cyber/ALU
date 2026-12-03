module oneBitFullAdder (
    input A, B, Cin,
    output Sum, CarryOut
);
    assign Sum = A ^ B ^ Cin;
    assign CarryOut = (A&B) | (A&Cin) | (B&Cin);
endmodule
