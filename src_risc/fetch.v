module fetch (
    input clk,
    input rst,
    input PCsrce,
    input [31:0] pctargete,

    output [31:0] instrd,
    output [31:0] pcplus4d,
    output [31:0] pcd
);

wire [31:0] pcf;
wire [31:0] pc_f;
wire [31:0] pcplus4f;
wire [31:0] instrf;

reg [31:0] instrf_reg;
reg [31:0] pcf_reg;
reg [31:0] pcplus4_reg;

instruction_music imem (
    .a(pcf),
    .rst(rst),
    .rd(instrf)
);

pc_pulse4 pc_plus (
    .pcpul(pcf),
    .add4(32'h00000004),
    .pcpul4(pcplus4f)
);

mux pcc (
    .a(pcplus4f),
    .b(pctargete),
    .c(PCsrce),
    .d(pc_f)
);

PC_top pccounter (
    .pcnext(pc_f),
    .pc(pcf),
    .clk(clk),
    .rst(rst)
);

always @(posedge clk or negedge rst)
begin
    if (!rst)
    begin
        instrf_reg  <= 32'h00000000;
        pcf_reg     <= 32'h00000000;
        pcplus4_reg <= 32'h00000000;
    end
    else
    begin
        instrf_reg  <= instrf;
        pcf_reg     <= pcf;
        pcplus4_reg <= pcplus4f;
    end
end

assign instrd    = instrf_reg;
assign pcd       = pcf_reg;
assign pcplus4d  = pcplus4_reg;

endmodule