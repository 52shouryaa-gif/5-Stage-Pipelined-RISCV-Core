module hazard (
    rs1e , rs2e , rdm , regwritem , rdw  , regwritew , forwardae , forwardbe  , rst
);
    input [4:0] rs1e , rs2e , rdm , rdw ;
    input regwritem , regwritew  , rst;

    output [1:0] forwardae  , forwardbe;

    assign forwardae = (rst == 1'b0) ? 2'b00 :
                       ((regwritem == 1'b1) & (rdm != 5'b00000)& (rdm == rs1e)) ? 2'b10 : 
                       ((regwritew) & (rdw != 5'b00000) & (rdw == rs1e)) ? 2'b01: 2'b00;
    
    assign forwardbe = (rst == 1'b0) ? 2'b00 :
                       ((regwritem == 1'b1 ) & (rdm != 5'b00000) & (rdm == rs2e)) ? 2'b10 : 
                       ((regwritew) & (rdw != 5'b00000) & (rdw == rs2e)) ? 2'b01: 2'b00;


endmodule