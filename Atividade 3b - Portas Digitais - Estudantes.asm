;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Fisica - UFRGS
;Prof. Milton A Tumelero
;
;Atividade 3b: Acesso as Portas Digitais
;
;Nesta atividade o objetivo � apertar um bot�o e acender um led, ao apertar o bot�o novamente o led desliga. Com filtro de timer


.include m328Pdef.inc
.org 0x0000
ldi  R16,low(RAMEND)            ; configura pilha em RAMEND
---  ---
---  ---
---  ---

call  ---                ; chama subrotina config_pins
---  R20                ; limpa R20 - registrato de controle de bot�o
---  ---                ; constante R20 = 0
ldi  R16,0xff                
mov  R14,R16            ; Escreve 0xff em R14 reg. de compara��o delay
---  ---                ; Limpa R13 = contador delay
---  ---                
mov  R12,R16            ; Escreve 0x01 em R12 - constante de controle bot�o

wait:                ; Espera bot�o ser apertado
sbic  PINB,3           ; Confere se porta b3 est� apertada - no estado low
---  ---              ; "se" n�o - ent�o volta para SR wait
---  ---      ; "se" sim - vai para SR filter_delay

filter_delay:        ; Espera R14 ciclos de clock - 255 * Tclock 
add   R13,R12           ; Soma R12 (um) no contador R13
cpse  R13,R14           ; Compara R13 - contagem atual com R14 - contagem m�xima
rjmp  filter_delay      ; "se" desigual retorna para filter_delay
rjmp  filter_check_button      ; "se" igual ent�o vai para check_button 

filter_check_button: ; Confere se o bot�o continua apertado
sbic  PINB,3            ; Confere se porta b3 est� apertada - no estado low
rjmp  wait              ; "se" n�o - ent�o volta para SR wait
rjmp  button            ; "se" sim - vai para SR filter_delay

button:              ; Analisa a fun��o do bot�o
---  R20,R21           ; compara R20 e R21
---  ---               ; "se" R20 = 1 led esta ligado e bot�o vai desligar vai para led_off 
---  ---               ; "se" R20 = 0 o led esta desligado e o bot�o vai ligar, vai para led_on

led_off:             ; Rotina para desligar LED
---  ---               ; Limpa R16
out  ---               ; seta low nsa saida da porta D
---  ---               ; Leva R20 para 0 - indicador que esta desligado
rjmp filter_reset      ;Vai para filter_reset

led_on:             ; Rotina para ligar o LED
---  ---               ; Seta o R16
out  PORTD,R16         ; Seta high na saida da porta D
---  ---               ; leva R20 para 1 - indicador que o led esta aceso
---  ---             ; vai para filter_reset

filter_reset:       ; Filtro para confirmar que bot�o foi solto
sbis  PINB,3          ; confere o estado do pino B3 o bot�o
rjmp  filter_reset     ; "se" esta low - continua apertado - volta para filter_reset
rjmp  wait             ; "se" esta high - foi solto - vai para wait

config_pins:    ; configuras as portas IO
---  ---            ; limpa R16
---	DDRB,R16	    ; configura porta B como entrada
---  ---            ; Seta R16
---	 ---     	    ; configura porta D como saida
---	PORTB,R16	    ; ativa pull-up em porta B
---  ---         	; Limpa R16
---	PORTD,R16	    ; limpa a porta D para saída - estado inicial desliga led
ret                 ; retorna para call