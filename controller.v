module controller(ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,clk, start,done,q0,qm1,eqz);
    input start,clk,q0,qm1,eqz;
    output reg ldA,ldQ,ldM,clrA,clrQ,clrff,sftA,sftQ,addsub,decr,ldcnt,done;

    reg [2:0] state;
    parameter S0=3'b000, S1=3'b001, S2=3'b010, S3=3'b011, S4=3'b100, S5=3'b101, S6=3'b110;

    always @(posedge clk) begin
        case(state)
           S0: if(start) state<=S1;
           S1: state<=S2;
           S2: #2 if({q0,qm1}==2'b01) state<=S3;
               else if({q0,qm1}==2'b10) state<=S4;
               else state<=S5;
           S3: state<=S5;
           S4: state<=S5;
           S5: #2 if(({q0,qm1}==2'b01) && !eqz) state<=S3;
               else if(({q0,qm1}==2'b10) && !eqz) state<=S4;
               else if(eqz) state<=S6;
           S6: state<=S6;
           default: state<=S0;
        endcase
    end

    always @(*) begin
        ldA=0; ldQ=0; ldM=0; clrA=0; clrQ=0; clrff=0;
        sftA=0; sftQ=0; addsub=0; decr=0; ldcnt=0; done=0;
        case(state)
            S1: begin ldM=1; clrA=1; clrff=1; ldcnt=1; end
            S2: ldQ=1;
            S3: begin addsub=1; ldA=1; end
            S4: begin addsub=0; ldA=1; end
            S5: begin sftA=1; sftQ=1; decr=1; end
            S6: done=1;
        endcase
    end
endmodule