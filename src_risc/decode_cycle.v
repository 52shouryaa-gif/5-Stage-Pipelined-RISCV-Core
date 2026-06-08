module decode_cycle(
instrd , 
pcplus4d ,
pcd ,
clk , 
rst , 
rdw,
resultw,
regwritew,
regwritee , resultsrce  , branche , alucontrole , alusrce ,
rd1e , rd2e , pce , rs1e , rs2e , rde , immexte , pcplus4e , memwritee
);
input clk , rst , regwritew;
input [31:0] instrd  , pcplus4d , pcd , resultw;
input [4:0] rdw;

output regwritee,alusrce,memwritee,resultsrce,branche;
output [2:0] alucontrole;
output [31:0] rd1e, rd2e, immexte;
output [4:0] rs1e, rs2e, rde;
output [31:0] pce, pcplus4e;


wire regwrited,alusrcd,memwrited,resultsrcd,branchd  ;
wire [2:0] alucontrold;
wire [31:0] rd1d , rd2d , immextd;
wire [1:0] immsrcd;

reg regwrited_r,alusrcd_r,memwrited_r,resultsrcd_r,branchd_r;
reg [2:0] alucontrold_r;
reg [31:0] rd1d_r, rd2d_r, immextd_r;
reg [4:0] rs1d_r, rs2d_r, rdd_r;
reg [31:0] pcd_r , pcplus4d_r;
 
control_top control_top( 
.opmain(instrd[6:0]),
.funct3(instrd[14:12]), 
.funct7(instrd[31:25]),
.resultsrc(resultsrcd),
.memwrite(memwrited),
.alusrc(alusrcd),
.immsrc(immsrcd),
.regwrite(regwrited),
.branch(branchd),
.alucntrl(alucontrold)
);

// check error at extend in future


extend extend(
    .instre(instrd),
    .immsrc(immsrcd),
    .immext(immextd)
    );

register_file register_file(
    .a1(instrd[19:15]),
    .a2(instrd[24:20]),
    .a3(rdw),
    .wd3(resultw),
    .clk(clk),
    .rst(rst),
    .we3(regwritew),
    .rd1(rd1d),
    .rd2(rd2d)
    );   
    always @(posedge clk or negedge rst) begin
if(rst == 1'b0) begin
    regwrited_r <= 1'b0;
    alusrcd_r <= 1'b0;
    memwrited_r <= 1'b0;
    resultsrcd_r <= 1'b0;
    rd1d_r <= 32'h00000000 ;
    rd2d_r<= 32'h00000000;
    immextd_r <= 32'h00000000;
    rs1d_r <= 5'b00000; 
    rs2d_r <= 5'b00000 ; 
    rdd_r <= 5'b00000;
    pcd_r <= 32'h00000000 ;
    pcplus4d_r <= 32'h00000000;
    alucontrold_r <= 3'b000;
    branchd_r <= 1'b0;
end
else begin
    regwrited_r <= regwrited;
    alusrcd_r <=  alusrcd;
    memwrited_r <= memwrited;
    resultsrcd_r <= resultsrcd;
    alucontrold_r <= alucontrold;
    rd1d_r <= rd1d;
    rd2d_r<=  rd2d;
    immextd_r <= immextd;
    rs1d_r <= instrd[19:15]; 
    rs2d_r <= instrd[24:20] ; 
    rdd_r <= instrd[11:7];
    pcd_r <= pcd;
    pcplus4d_r <= pcplus4d;
branchd_r <= branchd; 
end

    end
assign regwritee = regwrited_r;
 assign resultsrce = resultsrcd_r;
  assign branche = branchd_r ;
  assign alucontrole = alucontrold_r; 
  assign alusrce = alusrcd_r ;
assign rd1e = rd1d_r ;
assign rd2e = rd2d_r ;
assign pce = pcd_r ;
assign rs1e = rs1d_r ;
assign rs2e = rs2d_r ;
assign rde = rdd_r ;
assign immexte = immextd_r ;
assign pcplus4e = pcplus4d_r ;
assign memwritee = memwrited_r ;
endmodule