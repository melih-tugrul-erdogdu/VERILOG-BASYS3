// timescale kullanımı AI tarafından alınmıştır.

`timescale 1ns / 1ps // SİMULASYON İCİN

// GİRİS CİKİS TANİMLAMALARİ

module alu(
    input clk ,
    input [3:0] opcode , 
    input [3:0] ra_address , 
    input [3:0] rb_address ,
    input [3:0] rd_address , 
    input [7:0] mem_address , 
    input [7:0] w , // OMEGA
    output reg [7:0] out_data , 
    output reg B ,  // Ra > Rb
    output reg E ,  // Ra = Rb
    output reg K    // Ra < Rb
);

// RAM ve REGİSTER TANİMLAMALARİ

reg [7:0] RAM [0:255] ;
reg [7:0] R [0:15] ;

// DEFAULT

initial begin
    B = 1'b0 ;
    E = 1'b0 ;
    K = 1'b0 ;
    out_data = 8'b00000000 ;
end

// İSLEMLER

always @(posedge clk) begin

    case (opcode)
    4'b0000: begin // LOA
            R[rd_address] <= w ;
            out_data <= w ;
        end

    4'b0001: begin // REA
            R[rd_address] <= RAM[mem_address] ;
            out_data <= RAM[mem_address] ;
        end

    4'b0010: begin // STR
            RAM[mem_address] <= R[ra_address] ;
            out_data <= R[ra_address] ;
        end

    4'b0011: begin // MOV
            R[rd_address] <= R[ra_address] ;
            out_data <= R[ra_address] ;
        end

    4'b0100: begin // ADD
            R[rd_address] <= R[ra_address] + R[rb_address] ;
            out_data <= R[ra_address] + R[rb_address] ;
        end

    4'b0101: begin // SUB
            R[rd_address] <= R[ra_address] - R[rb_address] ;
            out_data <= R[ra_address] - R[rb_address] ;
        end

    4'b0110: begin // INC
            R[rd_address] <= R[ra_address] + 1 ;
            out_data <= R[ra_address] + 1 ;
        end
    
    4'b0111: begin // DEC
            R[rd_address] <= R[ra_address] - 1 ;
            out_data <= R[ra_address] - 1 ;
        end

    4'b1000: begin // AND
            R[rd_address] <= R[ra_address] & R[rb_address] ;
            out_data <= R[ra_address] & R[rb_address] ;
        end

    4'b1001: begin // ORX
            R[rd_address] <= R[ra_address] | R[rb_address] ;
            out_data <= R[ra_address] | R[rb_address] ;
        end
    
    4'b1010: begin // XOR
            R[rd_address] <= R[ra_address] ^ R[rb_address] ;
            out_data <= R[ra_address] ^ R[rb_address] ;
        end

    4'b1011: begin // NOT
            R[rd_address] <= ~R[ra_address] ;
            out_data <= ~R[ra_address] ;
        end

    4'b1100: begin // SHL
            R[rd_address] <= R[ra_address] << 1 ;
            out_data <= R[ra_address] << 1 ;
        end

    4'b1101: begin // SHR
            R[rd_address] <= R[ra_address] >> 1 ;
            out_data <= R[ra_address] >> 1 ;
        end

    4'b1110: begin // CMP
            if ($signed(R[ra_address]) > $signed(R[rb_address])) begin
                B <= 1'b1 ; E <= 1'b0 ; K <= 1'b0 ; 
            end else if ($signed(R[ra_address]) == $signed(R[rb_address])) begin
                B <= 1'b0 ; E <= 1'b1 ; K <= 1'b0 ;
            end else begin
                B <= 1'b0 ; E <= 1'b0 ; K <= 1'b1 ;
            end
        end
           
    4'b1111: begin // NEX
            // Hicbir sey yapma (No-Operation)
        end
    endcase
end

endmodule