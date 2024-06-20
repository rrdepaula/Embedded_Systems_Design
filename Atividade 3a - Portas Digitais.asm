;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Fisica - UFRGS
;Prof. Milton A Tumelero
;
;Atividade 3a: Acesso as Portas Digitais
;
;Nesta atividade o objetivo � apertar um bot�o e acender um bot�o que acende uma led enquanto o bot�o estiver apertado.


.include m328Pdef.inc
.org 0x0000
ldi  R16,low(RAMEND)
out  SPL,R16
ldi  R16,high(RAMEND)
out  SPH,R16

call	config_pins		;vai para SR wait

wait:			    ; espera comando para iniciar soma
sbic	PINB,3	    ; pula se um low for dados na porta B pino 5
rjmp	led_off	    ; reinicia wait
rjmp	led_on	    ; inicia a soma na SR start

led_on:             ; Rotina para ligar o LED
ser  R16            ; Seta o R16
out  PORTD,R16      ; Seta high na saida da porta D
rjmp wait           ; volta para loop

led_off:             ; Rotina para desligar LED
clr  R16            ; Limpa R16
out  PORTD,R16      ; seta low nsa saida da porta D
rjmp wait           ; volta para loop

config_pins:        ; configuras as portas IO
clr	R16
out	DDRB,R16	    ; configura porta B como entrada
ser	R16
out	DDRD,R16	    ; configura porta D como saida
out	PORTB,R16	    ; ativa pull-up em porta B
clr	R16				
out	PORTD,R16	    ; limpa a porta D para saída.
ret                 ; retorna para call

; Atualizado em 20 JUN 24