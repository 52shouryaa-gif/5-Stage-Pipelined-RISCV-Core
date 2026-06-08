module top_pipelining(clk , rst);

input clk , rst;

wire pcsrce  , regwritee , alusrce , memwritee , resultsrce , branche , regwritem , resultsrcm , memwritem   , regwritew , resultsrcw;
wire [2:0] alucontrole;
wire [4:0] rdw , rs1e , rs2e , rde , rdm ; 
wire [31:0] pctargete , instrd , pcplus4d , pcd , rd1e , rd2e , immexte , resultw , pce , pcplus4e ;
wire [31:0] writedatam , aluresultm , pcplus4m ,  aluresultw  , pcplus4w , readdataw;
wire [1:0]  forwardae , forwardbe;

fetch f (
    .clk(clk),
    .rst(rst),
    .PCsrce(pcsrce),
    .pctargete(pctargete),
    .instrd(instrd),
    .pcplus4d(pcplus4d),
    .pcd(pcd)
);

decode_cycle d (
.instrd(instrd) , 
.pcplus4d(pcplus4d) ,
.pcd(pcd) ,
.clk(clk), 
.rst(rst) , 
.rdw(rdw) ,
.resultw(resultw) ,
.regwritew(regwritew),
.regwritee(regwritee) ,
.resultsrce(resultsrce)  , 
.branche(branche) , 
.alucontrole(alucontrole) , 
.alusrce(alusrce) ,
.rd1e(rd1e) , 
.rd2e(rd2e) , 
.pce(pce) , 
.rs1e(rs1e) , 
.rs2e(rs2e) , 
.rde(rde) , 
.immexte(immexte) , 
.pcplus4e(pcplus4e) , 
.memwritee(memwritee)
);

execute_cycle e (
    .regwritee(regwritee) , 
    .resultsrce(resultsrce) , 
    .branche(branche) , 
    .alucontrole(alucontrole) , 
    .alusrce(alusrce) , 
    .memwritee(memwritee),
    .rd1e(rd1e) , 
    .rd2e(rd2e) , 
    .pce(pce) , 
    .rde(rde) , 
    .immexte(immexte) , 
    .pcplus4e(pcplus4e) , 
    .clk(clk) , 
    .rst(rst) , 
    .forwardae(forwardae) , 
    .forwardbe(forwardbe) ,
    .aluresultm(aluresultm) ,
    .resultw(resultw),
    .regwritem(regwritem) , 
    .resultsrcm(resultsrcm) , 
    .memwritem(memwritem) , 
    .writedatam(writedatam) , 
    .rdm(rdm) , 
    .pcplus4m(pcplus4m) , 
    .pcsrce(pcsrce) , 
    .pctargete(pctargete)
);

memory_cycle m (
    .aluresultm(aluresultm) ,
    .regwritem(regwritem) ,
    .resultsrcm(resultsrcm) ,
    .memwritem(memwritem) ,
    .writedatam(writedatam) ,
    .rdm(rdm) ,
    .pcplus4m(pcplus4m) , 
    .regwritew(regwritew) ,
    .readdataw(readdataw) ,
    .aluresultw(aluresultw) ,
    .rdw(rdw) , 
    .pcplus4w(pcplus4w) ,
    .resultsrcw(resultsrcw) ,
    .clk(clk) ,
    .rst(rst)
);

writeback_cycle w (
    .resultsrcw(resultsrcw) ,
    .aluresultw(aluresultw) ,
    .readdataw(readdataw) ,
    .pcplus4w(pcplus4w) ,
    .clk(clk) ,
    .rst(rst) ,
    .resultw(resultw)
);
 
 hazard h(
    .rst(rst),
    .rs1e(rs1e) , 
    .rs2e(rs2e) , 
    .rdm(rdm) , 
    .regwritem(regwritem) , 
    .rdw(rdw)  , 
    .regwritew(regwritew) , 
    .forwardae(forwardae) , 
    .forwardbe(forwardbe)
);
endmodule