module digital_controller(
    input Reset,
    input Enable,
    input A,
    input B,
    output Y
);

assign Y = ~Reset & Enable & A & B;

endmodule
