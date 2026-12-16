`timescale 1ns/1ps

module PPA_tb;

    reg [3:0] A;
    reg [3:0] B;
    reg Cin;

    wire [3:0] Sum;
    wire Cout;

    integer i, j, k;
    integer errors;

    reg [4:0] expected;

    // Instantiate PPA
    PPA uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        errors = 0;

        $display("======================================");
        $display(" 4-BIT PARALLEL PREFIX ADDER TEST");
        $display("======================================");

        // Exhaustive testing
        for (i = 0; i < 16; i = i + 1) begin

            for (j = 0; j < 16; j = j + 1) begin

                for (k = 0; k < 2; k = k + 1) begin

                    A = i;
                    B = j;
                    Cin = k;

                    #10;

                    expected = A + B + Cin;

                    // Compare actual and expected outputs
                    if ({Cout, Sum} !== expected) begin

                        errors = errors + 1;

                        $display("ERROR at time %0t", $time);
                        $display("A=%d B=%d Cin=%d", A, B, Cin);
                        $display("Expected = %b", expected);
                        $display("Obtained = %b", {Cout, Sum});

                    end

                end
            end
        end

        $display("--------------------------------------");

        if (errors == 0)
            $display("ALL 512 TEST CASES PASSED");
        else
            $display("%d TEST CASES FAILED", errors);

        $display("======================================");

        $finish;

    end

endmodule