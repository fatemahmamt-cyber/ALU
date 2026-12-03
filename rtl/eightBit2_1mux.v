module eightBit2_1mux (
    input [7:0] A, B,
    input S,
    output reg [7:0] muxOut
);
always @(*) begin
    case (S)
    1'b0: muxOut = A;
    1'b1: muxOut = B;
    default: muxOut = 8'b0;
    endcase
end
endmodule