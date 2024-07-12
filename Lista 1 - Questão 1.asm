
; Projeto de Sistemas Embarcados - FIS01237

; Lista de Exercícios 1
; 1) Monte um código que realize uma divisão de um número de 8 bits (dividendo) por outro de 8 bits (divisor).


.include "m328Pdef.inc"
.cseg
.org 0x0000

; Obs: 8 bits = 1 byte = 2^8 possibilidades = 256 possibilidades
; Representação natural: 0 a 255; Representação em Complemento B: -128 a 127
; Decimal: 0 a 255 ou -128 a 127
; Hexadecimal: 0x00 a 0xFF
; Binário: 00000000 a 11111111

; Resposta:
definicao:
    ldi R16,0xC8       ; 0xC8 = 200 ... R16 = Dividendo
    ldi R17,0x14       ; 0x14 = 20  ... R17 = Divisor
    clr R18             ; R18 = Quociente
    clr R19             ; R19 = Resto
    ldi R20,8           ; R20 vai ser usado para contagem de bits

divisao:
    lsl R16
    rol R19
    brcs pular_sub
    sub R19,R17
    inc R18

pular sub:
    lsl R18
    dec R20
    brne divisao

    ror R18

loop:
    nop
    rjmp loop
