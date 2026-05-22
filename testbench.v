`timescale 1ns / 1ps // SİMULASYON İCİN

module testbench(
    input clk ,          
    input btnC ,         
    input [15:0] sw ,    
    output [3:0] an ,    
    output [6:0] seg ,   
    output [2:0] led ,   
    output dp           
);
    // Noktayı söndürüyoruz.
    assign dp = 1'b1;

    // DEBOUNCER ( BU KISIMDA AI'DAN YARDIM ALINMISTIR. )
    reg btnC_sync_0;
    reg btnC_sync_1;
    reg btnC_clean;
    reg [19:0] debounce_counter;

    always @(posedge clk) begin
        btnC_sync_0 <= btnC;
        btnC_sync_1 <= btnC_sync_0;

        if (btnC_sync_1 == btnC_clean) begin
            debounce_counter <= 0;
        end else begin
            debounce_counter <= debounce_counter + 1;
            if (debounce_counter == 20'hFFFFF) begin 
                btnC_clean <= btnC_sync_1;
                debounce_counter <= 0;
            end
        end
    end

    // Moduller Arasi Kablolar
    wire [3:0] op ;
    wire [3:0] rd, ra, rb ; 
    wire [7:0] addr, omega, alu_out ;
    wire b, e, k ;

    // CMP için led atamaları 
    assign led[0] = b ; 
    assign led[1] = e ;
    assign led[2] = k ; 

    // 1. Kontrol Birimini Sisteme Ekle
    control_unit cu_inst (
        .instruction(sw) ,
        .opcode(op) ,
        .rd_address(rd) , 
        .ra_address(ra) , 
        .rb_address(rb) , 
        .mem_address(addr) ,
        .w(omega) 
    );

    // 2. ALU'yu Sisteme Ekle 
    alu alu_inst (
        .clk(btnC_clean) ,
        .opcode(op) , 
        .rd_address(rd) , 
        .ra_address(ra) , 
        .rb_address(rb) , 
        .mem_address(addr) , 
        .w(omega) , 
        .out_data(alu_out) , 
        .B(b) , 
        .E(e) , 
        .K(k) 
    );

    // NEGATİF SAYI KONTROLÜ VE MUTLAK DEĞER HESABI 
    reg [7:0] abs_val;
    reg is_negative;

    always @(*) begin
        // 7.bit isaret biti
        is_negative = alu_out[7]; 
        
        if (is_negative) begin
            abs_val = ~alu_out + 1;
        end else begin
            abs_val = alu_out;
        end
    end

    // BİNARY TO BCD DÖNÜŞTÜRÜCÜ
    reg [3:0] yuzler, onlar, birler ;
    always @(*) begin 
        yuzler = abs_val / 100 ;
        onlar  = (abs_val % 100) / 10 ; 
        birler = abs_val % 10 ;
    end 

    // 7-SEGMENT EKRAN TARAYICI (BU KISIMDA AI'DAN YARDIM ALINMISTIR.)
    reg [19:0] refresh_counter = 0;
    always @(posedge clk) begin 
        refresh_counter <= refresh_counter + 1;
    end 
    
    wire [1:0] led_activating_counter = refresh_counter[19:18]; 
    reg [3:0] active_digit; 
    reg [3:0] an_temp;

    always @(*) begin 
        case(led_activating_counter)
            2'b00: begin 
                an_temp = 4'b1110; // En sağdaki ekran (Birler)
                active_digit = birler;
            end 
            2'b01: begin 
                an_temp = 4'b1101; // Sağdan 2. ekran (Onlar)
                active_digit = onlar;
            end 
            2'b10: begin 
                an_temp = 4'b1011; // Sağdan 3. ekran (Yüzler)
                active_digit = yuzler;
            end 
            2'b11: begin 
                an_temp = 4'b0111; // En soldaki ekran (Eksi İşareti)
                // Sayı negatifse eksi kodunu (4'b1010) gönder, değilse boşluk bırak (4'b1111)
                active_digit = is_negative ? 4'b1010 : 4'b1111;
            end 
        endcase 
    end 
    
    assign an = an_temp;

    // RAKAMLARI 7-SEGMENT LEDLERİNE ÇEVİRME (Decoder)
    reg [6:0] seg_temp ;
    always @(*) begin
        case(active_digit)
            4'b0000: seg_temp = 7'b1000000; // "0"
            4'b0001: seg_temp = 7'b1111001; // "1"
            4'b0010: seg_temp = 7'b0100100; // "2"
            4'b0011: seg_temp = 7'b0110000; // "3"
            4'b0100: seg_temp = 7'b0011001; // "4"
            4'b0101: seg_temp = 7'b0010010; // "5"
            4'b0110: seg_temp = 7'b0000010; // "6"
            4'b0111: seg_temp = 7'b1111000; // "7"
            4'b1000: seg_temp = 7'b0000000; // "8"
            4'b1001: seg_temp = 7'b0010000; // "9"
            4'b1010: seg_temp = 7'b0111111; // "-"
            default: seg_temp = 7'b1111111; // "Boşluk / Sönük"
        endcase 
    end 
    
    assign seg = seg_temp;

endmodule