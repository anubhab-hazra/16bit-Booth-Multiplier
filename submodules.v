module shiftreg #(parameter W=32)(input [W-1:0] data_in, input s_in,clk,ld,clr,sft, output reg[W-1:0] data_out);
    always @(posedge clk) begin
        if(clr) data_out<= 0;
        else if(ld) data_out<= data_in;
        else if(sft) data_out<= {s_in,data_out[W-1:1]};
    end
endmodule

module PIPO #(parameter W=32)(input [W-1:0] data_in, input load,clk, output reg[W-1:0] data_out);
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

module ALU #(parameter W=32)(input [W-1:0] in1,in2, input addsub, output reg [W-1:0] out);
    always @(*) begin
        if(addsub==0) out=in1-in2;
        else out=in1+in2;
    end
endmodule

module counter(input clk,decr,ldcnt, output reg [5:0] data_out);
    always @(posedge clk) begin
        if(ldcnt) data_out<= 6'd32;
        else if(decr) data_out<= data_out-1;
    end
endmodule
