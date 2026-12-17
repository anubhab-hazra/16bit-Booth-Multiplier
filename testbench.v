module Booth_tb;
    reg [31:0] data_in;
    reg clk,start;
    wire ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,done,q0,qm1,eqz;

    Booth #(32) dp(ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,data_in,clk,q0,qm1,eqz);
    controller ctr(ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,clk, start,done,q0,qm1,eqz);

    initial begin
        clk = 1'b0;
        #3 start = 1'b1;
        #550 $finish;
    end

    always #5 clk = ~clk;
  
    initial begin
        #17 data_in = -32'd2147483648;
        #10 data_in = 32'd641287969;
    end

    initial begin
        $monitor($time,"A=%d Q=%d q0=%b qm1=%b M=%d Z=%d count=%d state=%d done=%b",dp.A,dp.Q,q0,qm1,dp.M,dp.Z,dp.count,ctr.state,done);
        $dumpfile("booth.vcd");
        $dumpvars(0,Booth_tb);
    end

    initial begin wait(done); #1 $display("product = %0d", $signed({dp.A[31:0], dp.Q})); end
endmodule
