module execute_cycle (
    regwritee , resultsrce , branche , alucontrole , alusrce , memwritee,
    rd1e , rd2e , pce , rde , immexte , pcplus4e , clk , rst , forwardae , forwardbe ,aluresultm ,resultw
    , regwritem , resultsrcm , memwritem , writedatam , rdm , pcplus4m , pcsrce , pctargete
);
   input regwritee,alusrce,memwritee,resultsrce,branche;
input [2:0] alucontrole;
input[1:0]  forwardae , forwardbe;
input [31:0] rd1e, rd2e, immexte , resultw;
input [4:0] rde;
input [31:0] pce, pcplus4e;
input clk , rst;

output memwritem , resultsrcm, regwritem  ,pcsrce;
output [31:0] writedatam , aluresultm , pcplus4m , pctargete;
output [4:0] rdm;

wire [31:0] srcae , srcbe , aluresultee , writedatae;
wire zeroe;

reg regwritee_r , resultsrce_r, memwritee_r;
reg [31:0] pcpulse4_r  , aluresultee_r , writedatae_r;
reg [4:0] rde_r;

ALU a(
    .srca(srcae),
    .srcb(srcbe),
    .alu_cntrl(alucontrole),
    .carry(),
    .overflow() , 
    .negative() , 
    .zero(zeroe) ,
    .aluresult(aluresultee)
    );


pc_pulse4 pc_pulse41(
    .pcpul(pce),
    .add4(immexte),
    .pcpul4(pctargete)
    );


mux3 rd1m(
    .a(rd1e) ,
    .b(resultw) , 
    .c(aluresultm) ,
    .s(forwardae) , 
    .d(srcae)
);


mux3 rd2m(
    .a(rd2e) , 
    .b(resultw) , 
    .c(aluresultm) , 
    .s(forwardbe) , 
    .d(writedatae)
);


mux d(
    .a(writedatae),
    .b(immexte),
    .c(alusrce),
    .d(srcbe)
    );

always @(posedge clk or negedge rst) begin
if(rst == 1'b0) begin
regwritee_r <= 1'b0;
resultsrce_r <= 1'b0;
memwritee_r <= 1'b0;
pcpulse4_r <= 32'h00000000;
aluresultee_r <= 32'h00000000;
writedatae_r <= 32'h00000000;
rde_r <= 5'b00000;
end

else begin
regwritee_r <= regwritee;
resultsrce_r <= resultsrce;
memwritee_r <= memwritee;
pcpulse4_r <= pcplus4e;
aluresultee_r <= aluresultee;
writedatae_r <= writedatae;
rde_r <= rde;
end

end
assign memwritem = memwritee_r;
assign resultsrcm = resultsrce_r;
assign regwritem = regwritee_r; 
assign writedatam = writedatae_r;
assign aluresultm = aluresultee_r;
assign pcplus4m = pcpulse4_r;
assign rdm = rde_r;
assign pcsrce = branche & zeroe;

endmodule