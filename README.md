# FPGA / VHDL Designs

Intel Quartus Prime ile VHDL'de yazdığım sayısal tasarımlar: temel mantık kapılarından, alt modüllerden oluşan 16 bitlik bir aritmetik mantık birimine (ALU) kadar.

![VHDL](https://img.shields.io/badge/VHDL-0071C5?style=flat-square)
![Quartus](https://img.shields.io/badge/Intel_Quartus_Prime-0071C5?style=flat-square&logo=intel&logoColor=white)
![Cyclone IV](https://img.shields.io/badge/FPGA-Cyclone_IV-0071C5?style=flat-square&logo=intel&logoColor=white)

## Projeler

| Proje | Ne yapıyor | Öne çıkan |
|---|---|---|
| [`logic_gates`](logic_gates) | A ve B girişlerine, basılan butona göre AND, OR veya NOR uygular | `process` ve `if/elsif` ile seçim, dalga formu simülasyonu |
| [`half_adder`](half_adder) | Yarım toplayıcı: `Sum = A xor B`, `Carry = A and B` | Dataflow tarzı tasarım |
| [`full_adder`](full_adder) | İki yarım toplayıcıdan oluşan tam toplayıcı | `component` ve `port map` ile hiyerarşik tasarım, şematik görünüm |
| [`button_led`](button_led) | Kart üzerindeki butonları LED'lere bağlama | Pin ataması ve tekli/çoklu çıkış sürme |
| [`arithmetic_logic_unit`](arithmetic_logic_unit) | 4 bitlik işlem koduyla 14 işlem yapan 16 bitlik ALU | 13 alt modül, `generic` parametre, Carry ve Zero bayrakları |

## 16 bitlik ALU

Her işlem ayrı bir VHDL modülünde yazıldı ve üst modülde birleştirildi. İşlem `operation_type` girişiyle seçiliyor:

| Kod | İşlem | Modül |
|---|---|---|
| `0000` | Sıfır çıkış | – |
| `0001` | Toplama (Carry bayrağı) | `nbitAdder.vhd` (ripple-carry) |
| `0010` | Çıkarma (Borrow bayrağı) | `nbitSubtractor.vhd` |
| `0011` | Çarpma | `nbitMultiplexer.vhd` |
| `0100` | Bölme | `nbitDivider.vhd` |
| `0101` | AND | `and_Gate.vhd` |
| `0110` | NAND | `nand_Gate.vhd` |
| `0111` | OR | `or_Gate.vhd` |
| `1000` | XOR | `xor_Gate.vhd` |
| `1001` | NOR | `nor_Gate.vhd` |
| `1010` | NOT A | `not_Gate.vhd` |
| `1011` | Bit sırasını ters çevirme | `nbitRotater.vhd` |
| `1100` | Mantıksal sağa kaydırma | `left_right_shifter.vhd` |
| `1101` | Mod alma | `mod_Calc.vhd` |

**Çıkışlar:** `C` (16 bit sonuç), `Carry_bit` (toplamada elde, çıkarmada borç), `ZeroFlag` (sonuç sıfırsa 1).

Simülasyon dalga formu: `arithmetic_logic_unit/Waveform.vwf`

## Donanım

Intel (Altera) Cyclone IV E ailesi; projelerde EP4CE6 ve EP4CE22 cihazları seçili. Pin atamaları her projenin `.qsf` dosyasında.

## Açmak ve simüle etmek

1. Proje klasöründeki `.qpf` dosyasını Quartus Prime ile açın.
2. **Processing → Start Compilation** ile derleyin.
3. Simülasyon için `.vwf` dosyasını açıp **Simulation → Run Functional Simulation** seçin.
