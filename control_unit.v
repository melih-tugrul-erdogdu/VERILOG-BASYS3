// timescale kullanımı AI tarafından alınmıştır.

`timescale 1ns / 1ps // SİMULASYON İCİN

module control_unit(
    input [15:0] instruction ,

    output reg [3:0] opcode ,
    output reg [3:0] ra_address ,
    output reg [3:0] rb_address , 
    output reg [3:0] rd_address ,
    output reg [7:0] mem_address ,
    output reg [7:0] w // OMEGA
);

always @(*) begin
    // DEFAULT DEGERLER

    opcode      = 4'b1111 ; // Varsayılan olarak NEX 
    ra_address  = 4'b0000 ;
    rb_address  = 4'b0000 ;
    rd_address  = 4'b0000 ;
    mem_address = 8'b00000000 ;
    w           = 8'b00000000 ;

    opcode = instruction[15:12];

    case(opcode)
        4'b0000: begin
            rd_address = instruction[11:8] ;
            w          = instruction[7:0] ;
        end

            // 4'b0001 (REA)
        4'b0001: begin
            rd_address  = instruction[11:8] ;
            mem_address = instruction[7:0] ;
        end

            // 4'b0010 (STR)
        4'b0010: begin
            ra_address  = instruction[11:8] ;
            mem_address = instruction[7:0] ;
        end

            // 4'b0011 (MOV), 4'b0110 (INC), 4'b0111 (DEC), 4'b1011 (NOT), 4'b1100 (SHL), 4'b1101 (SHR)
        4'b0011, 4'b0110, 4'b0111, 4'b1011, 4'b1100, 4'b1101: begin
            ra_address = instruction[11:8] ;
            rd_address = instruction[7:4] ;
        end

            // 4'b0100 (ADD), 4'b0101 (SUB), 4'b1000 (AND), 4'b1001 (ORX), 4'b1010 (XOR)
        4'b0100, 4'b0101, 4'b1000, 4'b1001, 4'b1010: begin
            ra_address = instruction[11:8] ;
            rb_address = instruction[7:4] ;
            rd_address = instruction[3:0] ;
        end

            // 4'b1110 (CMP)
        4'b1110: begin
            ra_address = instruction[11:8] ;
            rb_address = instruction[7:4] ;
        end

            // 4'b1111 (NEX)
        4'b1111: begin
                // BOS , Varsayilan Degerler Gecerli
        end

            // GUVENLİ CİKİS
        default: begin
            opcode = 4'b1111 ;
        end
    endcase
end

endmodule
 


 

