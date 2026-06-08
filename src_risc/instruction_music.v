`timescale 1ns / 1ps
module instruction_music(
    input [31:0] a,
    input rst,
    output [31:0] rd
    );
    reg [31:0] mem [0:1023];
   assign rd = (rst == 1'b0) ? {32{1'b0}}:mem[a[31:2]];
 initial begin
    $readmemh("mem.hex",mem);
  end
endmodule
