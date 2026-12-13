module Booth(ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,data_in,clk,q0,qm1,eqz);
    input ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,clk;
    input [15:0] data_in;
    output q0,qm1,eqz;
    wire [15:0] A,M,Q,Z;
    wire [4:0] count;
    assign q0 = Q[0];   

    assign eqz = ~|count;  //if all bits are 0, eqz becomes 1

    shiftreg AR(.data_in(Z),.s_in(A[15]),.clk(clk),.ld(ldA),.clr(clrA),.sft(sftA),.data_out(A));
    shiftreg QR(.data_in(data_in),.s_in(A[0]),.clk(clk),.ld(ldQ),.clr(clrQ),.sft(sftQ),.data_out(Q));

    dff QM1(.d(Q[0]),.clk(clk),.clr(clrff),.en(sftQ),.q(qm1));

    PIPO MR(.data_in(data_in),.load(ldM),.clk(clk),.data_out(M));

    ALU ALU1(.in1(A),.in2(M),.addsub(addsub),.out(Z));
    counter CN(.clk(clk),.decr(decr),.ldcnt(ldcnt),.data_out(count));
endmodule