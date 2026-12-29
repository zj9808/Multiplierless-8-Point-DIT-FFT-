module cla_4(cout,S,cin,A,B);

    output cout;
    output [3:0] S;
    input cin;
    input [3:0] A,B;
    wire [4:0] C;
    wire [3:0] G;
    wire [3:0] P;

    assign P[0] = A[0]^B[0];
    assign P[1] = A[1]^B[1];
    assign P[2] = A[2]^B[2];
    assign P[3] = A[3]^B[3];


    assign G[0] = A[0]&B[0];
    assign G[1] = A[1]&B[1];
    assign G[2] = A[2]&B[2];
    assign G[3] = A[3]&B[3];


    assign C[0] = cin;
    assign C[1] = G[0]|(C[0]&P[0]);
    assign C[2] = G[1]|(P[1]&G[0])|(P[1]&P[0]&C[0]);
    assign C[3] = G[2]|(G[1]&P[2])|(G[0]&P[1]&P[2])|(P[2]&P[1]&P[0]&C[0]);
    assign C[4] = G[3]|(P[3]&G[2])|(P[3]&P[2]&G[1])|(P[3]&P[2]&P[1]&G[0])|(P[3]&P[2]&P[1]&P[0]&C[0]);


    assign S[0] = A[0]^B[0]^C[0];
    assign S[1] = A[1]^B[1]^C[1];
    assign S[2] = A[2]^B[2]^C[2];
    assign S[3] = A[3]^B[3]^C[3];


    assign cout = C[4];



endmodule
