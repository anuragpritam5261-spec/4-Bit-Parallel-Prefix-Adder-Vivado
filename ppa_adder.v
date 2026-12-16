module PPA (
    input  [3:0] A,
    input  [3:0] B,
    input        Cin,
    output [3:0] Sum,
    output       Cout
);

    // Step 1: Generate and Propagate
    wire [3:0] P, G;

    assign P = A ^ B;
    assign G = A & B;

    // Step 2: First Prefix Stage
    wire [3:0] P1, G1;

    assign P1[0] = P[0];
    assign G1[0] = G[0];

    assign P1[1] = P[1] & P[0];
    assign G1[1] = G[1] | (P[1] & G[0]);

    assign P1[2] = P[2] & P[1];
    assign G1[2] = G[2] | (P[2] & G[1]);

    assign P1[3] = P[3] & P[2];
    assign G1[3] = G[3] | (P[3] & G[2]);

    // Step 3: Second Prefix Stage
    wire [3:0] P2, G2;

    assign P2[0] = P1[0];
    assign G2[0] = G1[0];

    assign P2[1] = P1[1];
    assign G2[1] = G1[1];

    assign P2[2] = P1[2] & P1[0];
    assign G2[2] = G1[2] | (P1[2] & G1[0]);

    assign P2[3] = P1[3] & P1[1];
    assign G2[3] = G1[3] | (P1[3] & G1[1]);

    // Step 4: Carry Calculation
    wire C1, C2, C3, C4;

    assign C1 = G2[0] | (P2[0] & Cin);
    assign C2 = G2[1] | (P2[1] & Cin);
    assign C3 = G2[2] | (P2[2] & Cin);
    assign C4 = G2[3] | (P2[3] & Cin);

    // Step 5: Sum Calculation
    assign Sum[0] = P[0] ^ Cin;
    assign Sum[1] = P[1] ^ C1;
    assign Sum[2] = P[2] ^ C2;
    assign Sum[3] = P[3] ^ C3;

    assign Cout = C4;

endmodule