module main_decoder (
    input  [6:0] opmain,
    input        zero,
    output       PCsrc,
    output       resultsrc,
    output       memwrite,
    output       alusrc,
    output reg [1:0] immsrc,    // FIX 1: Added 'reg' here!
    output       regwrite,
    output       branch,        
    output [1:0] aluop
);

    
    assign regwrite  = (opmain == 7'b0000011 | opmain == 7'b0110011 | opmain == 7'b0010011) ? 1'b1 : 1'b0;
    assign alusrc    = (opmain == 7'b0000011 | opmain == 7'b0100011 | opmain == 7'b0010011) ? 1'b1 : 1'b0;
    
    assign memwrite  = (opmain == 7'b0100011) ? 1'b1 : 1'b0;
    assign resultsrc = (opmain == 7'b0000011) ? 1'b1 : 1'b0;
    assign branch    = (opmain == 7'b1100011) ? 1'b1 : 1'b0;
    assign PCsrc     = branch & zero;               

    always @(*) begin
        case(opmain)
            // R-Type 
            7'b0110011: immsrc = 2'b00; 
            
            // I-Type ALU 
            7'b0010011: immsrc = 2'b00; 
            
            // I-Type Load 
            7'b0000011: immsrc = 2'b00; 
            
            // S-Type 
            7'b0100011: immsrc = 2'b01; 
            
            // B-Type 
            7'b1100011: immsrc = 2'b10; 
            
            // J-Type 
            7'b1101111: immsrc = 2'b11; 
            
            default: immsrc = 2'b00;
        endcase
    end

    assign aluop  = (opmain == 7'b1100011) ? 2'b01 :
                    (opmain == 7'b0110011) ? 2'b10 :
                                             2'b00;
                                          
endmodule