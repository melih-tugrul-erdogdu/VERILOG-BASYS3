# 8-Bit ALU Design on Basys 3 FPGA

## Project Overview 
This repository contains the Verilog implementation of an 8-bit Arithmetic Logic Unit (ALU) designed for the Basys 3 FPGA. Developed as a term project for the ING220 Digital Electronics course, this system features internal RAM, a register file, and a custom instruction set. 

Unlike basic ALU designs, this project includes advanced hardware handling such as button debouncing, signed number processing (2's complement), and dynamic Binary-to-BCD conversion for user-friendly decimal outputs on the 7-segment displays.

## 🛠 Hardware & Features
- **Word Length:** 1 Byte (8-bit) processing.
- **Memory (RAM):** 256 bytes ($2^8$) with 8-bit addressing.
- **Registers (R):** 16 general-purpose 8-bit registers with 4-bit addressing.
- **Inputs:** 16 physical switches (`sw[15:0]`) for 16-bit instruction input (Opcode + Addresses/Data).
- **Execution Clock:** Manual execution via the center button (`btnC`). A custom **Debouncer** is implemented to prevent multiple triggers from a single physical press.
- **Decimal & Signed Display:** The raw binary output is converted to BCD (Hundreds, Tens, Units). If the result is negative, it automatically calculates the absolute value and displays a minus sign (`-`) on the leftmost 7-segment display.
- **Flag Indicators:** 3 LEDs (`led[2:0]`) are dedicated to displaying Compare (CMP) operation flags: Greater (B), Equal (E), and Less (K) using signed comparisons.

## 💻 Instruction Set (16 Operations)
The first 4 bits of the input switches act as the Opcode:
- **Memory Operations:** LOA (Load), REA (Read), STR (Store), MOV (Move)
- **Arithmetic Operations:** ADD, SUB, INC (Increment), DEC (Decrement)
- **Logical Operations:** AND, ORX, XOR, NOT
- **Shift Operations:** SHL (Shift Left), SHR (Shift Right)
- **Control Operations:** CMP (Compare with signed values), NEX (No Operation)

## 🗂 Module Architecture
1. `control_unit.v`: The instruction decoder. It slices the 16-bit input into the opcode, register addresses (ra, rb, rd), memory addresses, and raw data ($\omega$).
2. `alu.v`: The core execution unit. It houses the RAM and Register arrays, performs the requested math/logic operation on the rising edge of the clock, and updates the flags.
3. `testbench.v`: The Top-Level module. It wires the control unit and ALU together, processes the ALU output (Sign check & BCD conversion), drives the 7-segment multiplexing (100MHz sys_clk), and manages the debounced button signal.
4. `constructor.xdc`: Basys 3 master constraint file mapping inputs/outputs to physical pins.

---

# Basys 3 FPGA Üzerinde 8-Bit ALU Tasarımı

## Proje Özeti
Bu depo, Basys 3 FPGA için tasarlanmış 8-bitlik bir Aritmetik ve Mantık Ünitesinin (ALU) Verilog kodlarını içermektedir. ING220 Sayısal Elektronik dersi dönem projesi olarak geliştirilen bu sistem; dahili RAM, yazmaç (register) bloğu ve özel bir komut seti barındırmaktadır.

Temel ALU tasarımlarından farklı olarak bu projede; fiziksel buton sıçramalarını önleyen (Debouncer), işaretli negatif sayıları işleyebilen (2'ye tümleyen) ve sonuçları 7-segment ekranda okunabilir onluk (decimal) formatta göstermek için dinamik Binary-BCD dönüşümü yapan gelişmiş donanım modülleri bulunmaktadır.

## 🛠 Donanım Özellikleri ve Yetenekler
- **Kelime Uzunluğu:** 1 Bayt (8-bit) veri işleme.
- **Bellek (RAM):** 8-bit adreslemeli 256 bayt ($2^8$) dahili hafıza.
- **Yazmaçlar (R):** 4-bit adreslemeli 16 adet 8-bit yazmaç.
- **Giriş Birimi:** 16-bitlik komut (Opcode + Adres/Veri) girişi için 16 fiziksel anahtar (`sw[15:0]`).
- **Saat Sinyali (Clock):** Orta buton (`btnC`) ile manuel adım işletimi. Butondaki fiziksel parazitleri engellemek için özel **Debouncer (Sinyal Temizleyici)** yazılmıştır.
- **İşaretli ve Onluk Gösterim:** Elde edilen ikilik (binary) sonuç, BCD formatına (Yüzler, Onlar, Birler) dönüştürülür. Sonucun negatif olması durumunda mutlak değer alınır ve en soldaki 7-segment ekranda eksi işareti (`-`) gösterilir.
- **Bayrak Göstergeleri:** Karşılaştırma (CMP) komutunun İşaretli (Signed) sonuçları olan Büyük (B), Eşit (E) ve Küçük (K) durumları ilk 3 LED (`led[2:0]`) üzerinden takip edilebilir.

## 💻 Komut Seti (16 İşlem)
Giriş anahtarlarının en anlamlı 4 biti Opcode (İşlem Kodu) olarak çalışır:
- **Bellek İşlemleri:** LOA (Yükle), REA (Oku), STR (Yaz), MOV (Taşı)
- **Aritmetik İşlemler:** ADD (Topla), SUB (Çıkar), INC (Artır), DEC (Azalt)
- **Mantıksal İşlemler:** AND, ORX, XOR, NOT
- **Kaydırma İşlemleri:** SHL (Sola Kaydır), SHR (Sağa Kaydır)
- **Kontrol İşlemleri:** CMP (İşaretli Karşılaştırma), NEX (İşlem Yapma)

## 🗂 Modül Mimarisi
1. `control_unit.v`: Komut çözücü. 16-bitlik girişi parçalayarak opcode, yazmaç adresleri (ra, rb, rd), bellek adresi ve ham veri ($\omega$) sinyallerini ayırır.
2. `alu.v`: Çekirdek işlem birimi. RAM ve Yazmaç dizilerini barındırır, saat sinyalinin yükselen kenarında istenen matematiksel/mantıksal işlemi yapar ve bayrakları günceller.
3. `testbench.v`: Tepe (Top) modül. Kontrol birimi ve ALU'yu birbirine bağlar. ALU çıkışını işler (İşaret kontrolü ve BCD dönüşümü), 100MHz sistem saati ile 7-segment ekran taramasını (multiplexing) yönetir ve buton debouncer işlemini gerçekleştirir.
4. `constructor.xdc`: Basys 3 üzerindeki fiziksel pin atamalarını (anahtar, buton, ekran, led) içeren kısıt (constraint) dosyası.
