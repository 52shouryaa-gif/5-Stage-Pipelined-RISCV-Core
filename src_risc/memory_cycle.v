module memory_cycle (
    aluresultm , regwritem , resultsrcm , memwritem , writedatam , rdm , pcplus4m , 
    regwritew , readdataw , aluresultw , rdw , pcplus4w , resultsrcw , clk , rst
);

    input clk , rst , regwritem , resultsrcm , memwritem;
    input [4:0] rdm;
    input [31:0] aluresultm , pcplus4m , writedatam;

 wire [31:0] readdatam;

    output regwritew , resultsrcw;
    output [31:0] aluresultw  , pcplus4w , readdataw;
    output [4:0] rdw;

reg [31:0] aluresultm_r , pcplus4m_r , readdatam_r;
reg regwritem_r , resultsrcm_r;
reg [4:0] rdm_r;

    Data_memory Data_mem(
    .ad(aluresultm),
    .clk(clk),
    .rst(rst),
    .WD(writedatam),
    .WE(memwritem),
    .readdata(readdatam)
    );

    always @ (posedge clk or negedge rst) begin
       if(rst == 1'b0) begin
    regwritem_r <= 1'b0;
    resultsrcm_r <= 1'b0;
    rdm_r <= 5'b00000;
    readdatam_r <= 32'h00000000;
    pcplus4m_r <= 32'h00000000;
    aluresultm_r <= 32'h00000000;
end
else begin

     regwritem_r <= regwritem;
    resultsrcm_r <= resultsrcm;
    rdm_r <= rdm;
    readdatam_r <= readdatam;
    pcplus4m_r <= pcplus4m;
    aluresultm_r <= aluresultm;

end

end
    assign regwritew = regwritem_r;
    assign resultsrcw = resultsrcm_r;
    assign rdw = rdm_r;
    assign readdataw = readdatam_r;     
    assign pcplus4w = pcplus4m_r;
    assign aluresultw = aluresultm_r;



endmodule