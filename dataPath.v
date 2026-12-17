module Booth(ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,data_in,clk,q0,qm1,eqz);
    parameter N = 32;
    input ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,clk;
    input [N-1:0] data_in;
    output q0,qm1,eqz;

    wire [N:0]   A,M,Z;      
    wire [N-1:0] Q;          
    wire [5:0]   count;
    assign q0 = Q[0];

    assign eqz = ~|count;

    shiftreg #(N+1) AR(.data_in(Z),.s_in(A[N]),.clk(clk),.ld(ldA),.clr(clrA),.sft(sftA),.data_out(A));  
    shiftreg #(N)   QR(.data_in(data_in),.s_in(A[0]),.clk(clk),.ld(ldQ),.clr(clrQ),.sft(sftQ),.data_out(Q)); 

    dff QM1(.d(Q[0]),.clk(clk),.clr(clrff),.en(sftQ),.q(qm1));

    PIPO #(N+1) MR(.data_in({data_in[N-1],data_in}),.load(ldM),.clk(clk),.data_out(M));   

    ALU #(N+1) ALU1(.in1(A),.in2(M),.addsub(addsub),.out(Z));   
    counter CN(.clk(clk),.decr(decr),.ldcnt(ldcnt),.data_out(count));
endmodule
