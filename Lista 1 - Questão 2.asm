
; Projeto de Sistemas Embarcados - FIS01237

; Lista de Exercícios 2
; 2) Monte um código que realize o produto de um número de 16 bits por um outro de 16 bits, ambos inteiros e positivos.


.include "m328Pdef.inc"
.cseg
.org 0x0000


; Obs: 16 bits = 2 byte = 2^16 possibilidades = 65.536 possibilidades
; Representação natural: 0 a 65.536; Representação em Complemento B: -32.768 a 32.767
; Hexadecimal: 0x0000 a 0xFFFF
; Binário: 0000000000000000 a 1111111111111111

; Resposta:

; Dividendo = 24396
; Divisor = 7

