;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Fisica - UFRGS
;Prof. Milton A Tumelero
;
;Atividade 4a: Piscar led com Timers
;
;Nesta atividade o objetivo � fazer um led piscar, com tempo toff e outro tempo ton, utilizando timers e um bot�o de liga e desliga.
.include m328Pdef.inc
.org 0x0000

ldi  R16,low(RAMEND)            ; configura pilha em RAMEND
out  SPL,R16
ldi  R16,high(RAMEND)
out  SPH,R16

call  ---  ; chama subrotina config_pins
call  --- ; chama rotina de configura��o do timer

clr  R13                ; Limpa R13 = contador delay
clr  R20                ; limpa R20 - registrador de controle de bot�o
clr  R21                ; limpa R21 - registrador de controle de led
clr  R22                ; constante R22 = 0
ldi  R16,0xff
mov  R14,R16            ; Escreve 0xff em R14 reg. de compara��o delay

wait:                ; Espera bot�o ser apertado
--- ---           ; Confere se porta b3 est� apertada - no estado low
--- ---      ; "se" sim - vai para SR filter_delay
--- ---            ; "se" bot�o n�o esta apertado, confere estado do led
--- ---        ; "se" estad do led � piscando ent�o vai para led state
--- ---              ; "se" n�o - ent�o volta para SR wait

filter_delay:        ; Espera R14 ciclos de clock - 255 * Tclock
inc   R13           ; Soma R12 (um) no contador R13
cpse  R13,R14           ; Compara R13 - contagem atual com R14 - contagem m�xima
rjmp  filter_delay      ; "se" desigual retorna para filter_delay
rjmp  filter_check_button      ; "se" igual ent�o vai para check_button

filter_check_button: ; Confere se o bot�o continua apertado
clr   R13
sbic  PINB,3           ; Confere se porta b3 est� apertada - no estado low
rjmp  wait              ; "se" n�o - ent�o volta para SR wait
rjmp  button            ; "se" sim - vai para SR filter_delay

button:              ; Analisa a fun��o do bot�o
cpse  R20,R21           ; compara R20 e R21
rjmp  led_off           ; "se" R20 = 1 led esta ligado e bot�o vai desligar vai para led_off
rjmp  led_blink            ; "se" R20 = 0 o led esta desligado e o bot�o vai ligar, vai para led_blink

led_off:             ; Rotina para desligar LED
--- ---               ; Limpa R16
--- ---         ; seta low nsa saida da porta D
--- ---               ; Leva R20 para 0 - indicador que esta desligado
--- ---      ;Vai para filter_reset

led_blink:             ; Rotina para ligar o LED
--- ---               ; incrementa R20
--- ---               ; vai para filter_reset

filter_reset:       ; Filtro para confirmar que bot�o foi solto
sbis  PINB,3          ; confere o estado do pino B3 o bot�o
rjmp  filter_reset     ; "se" esta low - continua apertado - volta para filter_reset
rjmp  wait             ; "se" esta high - foi solto - vai para wait

led_state:               ; define o estado do led piscando
--- ---                  ; confere estado do led r21
--- ---                  ; "se" led esta off ent�o liga led_blink_on
--- ---                   ; "se" led esta on ent�o desliga led_blink_off

led_blink_on:          ; liga led
--- ---              ; seta R16
--- ---         ; seta high nsa saida da porta D
--- ---               ; incrementa R21 - indica que led foi ligado
--- ---               ; Limpa R16
--- ---        ; Limpa timer 1
--- ---          ; Ajusta compara��o do timer - tempo on
--- ---        ; vai para wait_blink

led_blink_off:         ; desliga led
--- ---               ; Limpa R16
--- ---          ; seta low nsa saida da porta D
--- ---               ; decrementa R21 - indica que led foi desligado
--- ---                ; Limpa R16
--- ---         ; Limpa timer 1
--- ---           ; Ajusta compara��o do timer - tempo off
--- ---         ; vai para wait_blink

wait_blink:            ; espera led para piscar
--- ---         ; leitura to tcnt1H
--- ---            ; compara com tempo
--- ---         ; "se" na� passou tempo volta para wait_blink
--- ---               ; "se" passou o tempo volta para wait

config_pins:    ; configuras as portas IO
clr	R16             ; limpa R16
out	DDRB,R16	    ; configura porta B como entrada
ser	R16             ; Seta R16
out	DDRD,R16	    ; configura porta D como saida
out	PORTB,R16	    ; ativa pull-up em porta B
clr	R16				; Limpa R16
out	PORTD,R16	    ; limpa a porta D para saída - estado inicial desliga led
ret                 ; retorna para call

config_timer:
--- ---      
--- ---             ;Configura modo normal sem portas OC
--- ---      
--- ---             ;Configura clk com prescaler de 1024
--- ---                    ; Limpar R16
--- ---             ;Limpar o timer 1H
--- ---             ;Limpar o timer 1H
--- ---             ;Ajusta o comparador A low do timer 1 para 0
--- ---               ; Ajusta R16 para 10
--- ---             ;Ajusta o comparador A high do timer 1 para 10
---
