module shiftreg(input [15:0] data_in, input s_in,clk,ld,clr,sft, output reg[15:0] data_out);
    always @(posedge clk) begin
        if(clr) data_out<= 0;
        else if(ld) data_out<= data_in;
        else if(sft) data_out<= {s_in,data_out[15:1]};
    end
endmodule

module PIPO(input [15:0] data_in, input load,clk, output reg[15:0] data_out);
    always @(posedge clk) begin
        if(load) data_out<= data_in;
    end
endmodule

module dff(input d,clk,clr,en, output reg q);
    always @(posedge clk) begin
        if(clr) q<= 0;
        else if(en) q<= d;
    end
endmodule

module ALU(input [15:0] in1,in2, input addsub, output reg [15:0] out);
    always @(*) begin
        if(addsub==0) out=in1-in2;
        else out=in1+in2;
    end
endmodule

module counter(input clk,decr,ldcnt, output reg [4:0] data_out);
    always @(posedge clk) begin
        if(ldcnt) data_out<= 5'd16;
        else if(decr) data_out<= data_out-1;
    end
endmodule