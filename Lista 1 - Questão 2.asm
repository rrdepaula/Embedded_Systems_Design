
; Projeto de Sistemas Embarcados - FIS01237

; Lista de Exercícios 2
; 2) Monte um código que realize o produto de um número de 16 bits por um outro de 16 bits, ambos inteiros e positivos.


.include "m328Pdef.inc"
.cseg
.org 0x0000

    rjmp definicao
; Obs: 16 bits = 2 byte = 2^16 possibilidades = 65.536 possibilidades
; Representação natural: 0 a 65.536; Representação em Complemento B: -32.768 a 32.767
; Hexadecimal: 0x0000 a 0xFFFF
; Binário: 0000000000000000 a 1111111111111111

; Resposta:

; Dividendo = d24396 = 0x5F4C
; Divisor   =     d7 = 0x0007

definicao:
    ldi R16,0x5F    ; Carrega dividendo em R16:R17
    ldi R17,0x4C

    ldi R18,0x00    ; Carrega divisor em R18:R19
    ldi R19,0x07

    clr R20         ; Limpa quociente alto
    clr R21         ; Limpa quociente baixo
    clr R22         ; Limpa resto alto 
    clr R23         ; Limpa resto baixo

    ldi R24,16      ; R24 vai ser usado para contagem de bits

divisao:   
; Deslocar dividendo a esquerda uma posicao
    lsl R16
    rol R17
    rol R22
    rol R23

; Comparar resto com divisor
    cp R23, R19
    cpc R22, R18
    brlo pular_sub    ; Se resto < divisor, pular subtracao

; Subtrair divisor do resto
    sub R23, R19
    sbc R22, R18

; Incrementar quociente
    inc R21
    rol R20


pular_sub:
    dec R24            ; Decrementar contador de bits
    brne divisao       ; Repetir até todos os bits serem processados

; Corrigir quociente
    ror R21
    ror R20

fim:
    nop
    rjmp fim


; Resposta: 0x2F em R20 e 0xA6 em R21