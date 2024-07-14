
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
    clr R18            ; R18 = Quociente
    clr R19            ; R19 = Resto

    ldi R20,8          ; R20 vai ser usado para contagem de bits

divisao:
    lsl R16            ; Desloca para a esquerda o dividendo no carry
    rol R19            ; Rotaciona para esquerda o resto com carry
    brcs pular_sub     ; Se carry estiver definido, pula subtracao

    cp R19,R17         ; Compara resto com divisor
    brlo pular_sub     ; Se resto < divisor, pula subtracao

    sub R19,R17        ; Subtrai divisor do resto
    inc R18            ; Incrementa quociente

pular_sub:
    lsl R18            ; Desloca quociente para a esquerda
    dec R20            ; Decrementa contagem dos bits
    brne divisao       ; Repete at que todos os bits sejam processados

    ror R18            ; Rotaciona quociente para a direita para corrigir o valor final

loop:
    nop
    rjmp loop
