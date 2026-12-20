module digital_controller_tb;

reg Reset, Enable, A, B;
wire Y;

digital_controller dut (
    .Reset(Reset),
    .Enable(Enable),
    .A(A),
    .B(B),
    .Y(Y)
);

initial begin
    $monitor("Reset=%b Enable=%b A=%b B=%b Y=%b",
             Reset, Enable, A, B, Y);

    Reset=0; Enable=0; A=0; B=0;
    #10 Reset=0; Enable=1; A=1; B=1;
    #10 Reset=1; Enable=1; A=1; B=1;
    #10 Reset=0; Enable=1; A=0; B=1;
    #10 Reset=0; Enable=1; A=1; B=1;
    #10 $finish;
end

endmodule
