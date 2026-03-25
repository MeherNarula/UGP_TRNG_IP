module sr_latch (
    input  wire S,
    input  wire R,
    output wire Q,
    output wire Qbar
);

    assign Q    = ~(R | Qbar);
    assign Qbar = ~(S | Q);

endmodule

#testbench

`timescale 1ns/1ps

module sr_latch_tb;

    reg  S;
    reg  R;
    wire Q;
    wire Qbar;

    // Instantiate DUT
    sr_latch dut (
        .S(S),
        .R(R),
        .Q(Q),
        .Qbar(Qbar)
    );

    initial begin
        // Initialize
        S = 0;
        R = 0;
        #20;

        // Set
        S = 1; R = 0;
        #20;

        // Hold
        S = 0; R = 0;
        #20;

        // Reset
        S = 0; R = 1;
        #20;

        // Illegal (metastable region)
        S = 1; R = 1;
        #20;

        // Back to hold
        S = 0; R = 0;
        #20;

        $finish;
    end

endmodule