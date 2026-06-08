`timescale 1ns / 1ps

module register_file(
    input [4:0] a1,
    input [4:0] a2,
    input [4:0] a3,
    input [31:0] wd3,
    input clk,rst,
    input we3,
    output [31:0] rd1,
    output [31:0] rd2
    );

    reg [31:0] register[31:0];
    
    // WRITE LOGIC
    always @(posedge clk) begin
        if(we3 && (a3 != 5'd0)) begin 
           register[a3] <= wd3;
        end
    end
    
    // READ LOGIC
    assign rd1 = (rst == 1'b0 || a1 == 5'd0) ? 32'd0 : register[a1];
    assign rd2 = (rst == 1'b0 || a2 == 5'd0) ? 32'd0 : register[a2];
    
    
    initial begin
        register[0] = 32'h00000000;
    end
    
endmodule