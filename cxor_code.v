
module trng (
    input  wire in1,
    input  wire in2,
    output wire out1,
    output wire out2
);

    assign out1 = out2 ^ in1;
    assign out2 = out1 ^ in2;

endmodule



#testbench


`timescale 1ns/1ps

module trng_testbench;

    reg  in1;
    reg  in2;
    wire out1;
    wire out2;

    // Instantiate DUT
    trng dut (
        .in1(in1),
        .in2(in2),
        .out1(out1),
        .out2(out2)
    );

    // Stimulus
    initial begin
        // Initialize inputs
        in1 = 1'b0;
        in2 = 1'b1;

      #1000

        // Stop simulation
        $finish;
    end

endmodule

