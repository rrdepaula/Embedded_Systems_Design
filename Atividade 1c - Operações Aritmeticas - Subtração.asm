      ; Projeto de Sistemas Embarcados - FIS01237
      ; Instituto de Física - UFRGS
      ; Prof. Milton A Tumelero

      ; Atividade 1c: Operações Aritméticas - Subtracao

      ; Definicoes e diretivas



.org 0x0000

inicio:

ldi      R16,0x1f            ; R16 = 31
ldi      R17,0x22            ; R17 = 34
sub      R17,R16             ; Subtrai 34 - 31  R17 = 3 = 0x3 = b0000.0011

                             ; SUB = Subtract two registers

ldi      R16,0x1f            ; R16 = 31
ldi      R17,0x22            ; R17 = 34
sub      R16,R17             ; Subtrai 31 - 34  R16 = -3 = b1000.0011 = b1111.1101

ldi      R16,0xd2            ; R16 = 210
ldi      R17,0x22            ; R17 = 34
sub      R17,R16             ; Subtrai 34 - 210  R17 = -176 = b1.1011.0000 = b1.0101.0000

ldi      R16,0xd2            ; R16 = 210
ldi      R17,0x00            ; R17:R16 = 0x00d2 = 210
ldi      R18,0x22            ; R18 = 34
ldi      R19,0x00            ; R19:R18 = 0x0022 = 34
sub      R18,R16             ; Subtrai 34 - 210  R18 = 80 = 0x50 = b0101.0000
sbc      R19,R17             ; Subtrai 0 - 0 - 1  R19 = -1 = 0xFF = b1111.1111
                             ; R19:R18 = 0xFF50 = b1111.1111.0101.0000 = 65360 = -176


                             ; SBC = Subtract with carry two registers


ldi      R16,0x09            ; R16 = 9 = b0001001
neg      R16                 ; R16 = -9 = 0xF7 = 247      - 9 = 0 - 9 = 256 – 9 = 247 = 0x00 – R16


                             ; NEG = Two’s complement (Rd = 0x00 - Rd)


ldi      R16,0x1f            ; R16 = 31
ldi      R17,0x22            ; R17 = 34
neg      R17                 ; R17 = -34 = 222 = 0xDE = b1101.1110
add      R17,R16             ; R17 - R16 = -34 + 31 = -3 = 253 = 0xFD = b1111.1101
com      R17                 ; R17 = 3 = 0x03 = b0000.0011, pois  3 = 256 – 253 = 0x00 – R17

                             ; COM = One’s complement (Rd = 0xFF - Rd)

ldi      R16,0x05
mov      R17,R16
neg      R17
mov      R18,R17
neg      R18
ldi      R16,0xF0
mov      R17,R16
neg      R17
mov      R18,R17
neg      R18


rjmp inicio
