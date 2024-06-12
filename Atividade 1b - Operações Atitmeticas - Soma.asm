;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Física - UFRGS
;Prof. Milton A Tumelero
;
;Atividade 2: Sequencia de Fibonacci                               ;
; O Código desta atividade gera a sequência de Fibonacci, F(i)=F(i-1)+F(i-2) e guarda em unidades de 2bytes da mram (2x8bits)  ;

; Definiþ§es e diretivas

.include "m328Pdef.inc"
.cseg
.org 0x0000

; soma simples

ldi        R16,0x1f             ; R16 = 31
ldi        R17,0x22            ; R16 = 34
add      R16,R17             ; Soma 31+34  R16 = 65 = 0x41
mov       R2,R16

; soma com overflow

ldi        R16,0xef
ldi        R17,0x00            ; R17:R16 = 239
ldi        R18,0x22
ldi        R19,0x00            ; R19:R18 = 34
add      R16,R18             ; Soma 239+34  R16 = 17 = 0x11
adc      R17,R19             ; Soma 0 + 0 + 1  R17 = 1 = 0x01  R17:R16 = 0x0111 = 273

mov     R4,R17
mov     R3,R16

; soma de 16 bits

ldi        R16,0xef
ldi        R17,0xf5            ; R17:R16 = 0xf5ef = 62959
ldi        R18,0x22
ldi        R19,0x53            ; R19:R18 = 0x5322 = 21282
clr        R20                     ; R20 = 0
clr        R21                     ; R21 = 0
add      R16,R18             ; Soma 239 + 34 = 273  R16 = 0x11 =  17
adc      R17,R19             ; Soma 245 + 83 + 1 = 329  R17 = 73 = 0x49
adc      R20,R21             ; Soma 0 + 0 + 1 = 1  R20 = 1 = 0x01  R20:R17:R16 = 0x014911 = 82241

mov      R7,R20
mov      R6,R17
mov      R5,R16

loop:
nop
rjmp      loop
