module top_tb;

    reg clk = 0 , rst;

   
    top_pipelining uut (
        .clk(clk),
        .rst(rst)
    );

    
    always begin
        #50 clk = ~clk;
    end

    
    initial begin
        rst = 1'b0;  
        #200;
        rst = 1'b1; 
        #1000;
        $finish;
    end

    
 
endmodule
