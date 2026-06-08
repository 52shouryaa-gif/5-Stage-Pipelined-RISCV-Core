module extend(
    input [31:0] instre,
    input [1:0]  immsrc,  // 2 bits to handle I, S, B, and J types
    output reg [31:0] immext 
);

    always @(*) begin
        case(immsrc)
            // I-Type 
            2'b00: immext = {{20{instre[31]}}, instre[31:20]}; 
            
            // S-Type 
            2'b01: immext = {{20{instre[31]}}, instre[31:25], instre[11:7]}; 
            
            // B-Type  
            2'b10: immext = {{20{instre[31]}}, instre[7], instre[30:25], instre[11:8], 1'b0}; 
            
            // J-Type 
            2'b11: immext = {{12{instre[31]}}, instre[19:12], instre[20], instre[30:21], 1'b0}; 
            
            default: immext = 32'h00000000;
        endcase
    end

endmodule