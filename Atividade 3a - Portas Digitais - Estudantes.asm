        ; Projeto de Sistemas Embarcados - FIS01237
        ; Instituto de Fisica - UFRGS
        ; Prof. Milton A Tumelero

        ; Atividade 3a: Acesso as Portas Digitais

        ; Nesta atividade o objetivo e apertar um botao que acende um led enquanto o botao estiver apertado.


.include m328Pdef.inc
.org 0x0000
ldi   R16,low(RAMEND)   ; Configura pilha
out   SPL,R16
ldi   R16, high(RAMEND)
out   SPH,R16


call	config_pins		   ; Vai para SR (subrotina) config_pins


wait:			             ; Espera comando para iniciar soma
sbic	PINB,3	         ; Pula se um low for dados na porta B pino 5
rjmp	led_off          ; Desliga led
rjmp  led_on           ; Liga led


led_on:                ; Rotina para ligar o LED
ser   R16              ; Seta (high em) o R16
out   PORTD, R16       ; Seta high na saida da porta D
rjmp  wait             ; Volta para loop


led_off:               ; Rotina para desligar LED
clr   R16              ; Limpa R16
out   PORTD, R16       ; Seta low na saida da porta D
rjmp  wait             ; Volta para loop


config_pins:           ; Configura as portas IO
clr	  R16
out	  DDRB,R16	       ; Configura porta B como entrada
ser   R16
out   DDRD, R16	       ; Configura porta D como saida
out	  PORTB,R16	       ; Ativa pull-up em porta B
clr	  R16
out   PORTD, R16       ; Limpa a porta D para saída
ret                    ; Retorna para call

; Atualizado em 20 JUN 24