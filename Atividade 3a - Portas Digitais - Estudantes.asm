;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Fisica - UFRGS
;Prof. Milton A Tumelero
;
;Atividade 3a: Acesso as Portas Digitais
;
;Nesta atividade o objetivo � apertar um bot�o e acender um bot�o que acende uma led enquanto o bot�o estiver apertado.


.include m328Pdef.inc
.org 0x0000
---  R16,low(RAMEND)   ;Configura pilha
---  SPL,R16           
---
---  SPH,---

call	config_pins		;vai para SR wait

wait:			    ; espera comando para iniciar soma
sbic	PINB,3	    ; pula se um low for dados na porta B pino 5
rjmp	---	         ; desliga led
---   	         ; liga led

led_on:             ; Rotina para ligar o LED
ser  R16            ; Seta o R16
---                 ; Seta high na saida da porta D
---                 ; volta para loop

led_off:            ; Rotina para desligar LED
---                 ; Limpa R16
---                 ; seta low nsa saida da porta D
rjmp wait           ; volta para loop

config_pins:        ; configuras as portas IO
clr	R16
---	DDRB,R16	    ; configura porta B como entrada
---
---         	    ; configura porta D como saida
out	PORTB,R16	    ; ativa pull-up em porta B
---				
---         	    ; limpa a porta D para saída.
ret                 ; retorna para call