module mux3 (
    a , b , c , s , d
);
 input [31:0] a , b , c ;
 input [1:0] s ;
 output [31:0] d ;
 assign d =  (s == 2'd0) ? a:
             (s == 2'd1) ?b:
             (s == 2'd2) ? c: 32'd0 ;   
endmodule