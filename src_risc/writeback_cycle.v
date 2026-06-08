module writeback_cycle ( resultsrcw , aluresultw , readdataw , pcplus4w , clk , rst,
           resultw  );

input clk , rst ,  resultsrcw;
input [31:0] aluresultw , readdataw , pcplus4w;

output [31:0] resultw;

mux www (
    .a(aluresultw),
    .b(readdataw), 
    .c(resultsrcw),
    .d(resultw)   
);
 
endmodule