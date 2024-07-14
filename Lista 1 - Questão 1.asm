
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


; Explicação:
;    Inicialização:
; Carregar o dividendo em R16.
; Carregar o divisor em R17.
; Limpar o registrador R18 para o quociente.
; Limpar o registrador R19 para o resto.
;
;   Laço:
; Definir um contador de bits para 8, pois estamos lidando com números de 8 bits.
; Em cada iteração do laço, deslocar o dividendo para a esquerda e o resto para a esquerda através do carry.
; Se o carry estiver definido ou o resto for menor que o divisor, pular a subtração.
; Se o resto for maior ou igual ao divisor, subtrair o divisor do resto e incrementar o quociente.
; Deslocar o quociente para a esquerda.
; Decrementar a contagem de bits e repetir até que todos os bits sejam processados.
;
;   Corrigir o Quociente:
; Rotacionar o quociente para a direita para corrigir seu valor final.
;
; Este exemplo oferece uma operação básica de divisão não assinada. Para divisão assinada ou operações mais complexas, passos adicionais são necessários para lidar com bits de sinal e condições de overflow.