;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Fisica - UFRGS
;Prof. Milton A Tumelero
;
;Atividade 4b: Uso de PWM
;
;Nesta atividade, um LED na porta B5 � acionado por um bot�o na porta B4. Ap�s o bot�o ser acionado, o led come�ar a brilhar com luminisidade que vai de 0% a 100% aumentando gradtivamente ao longo de 10 s. Ap�s isso desliga e � acionado novamente com um novo aperto do bot�o.

.include m328Pdef.inc
.org 0x0000
rjmp	inicio		;vai para SR inicio

inicio:
;configura pilha
ldi    R16,low(RAMEND)
out    SPL,R16
ldi    R16,high(RAMEND)
out    SPH,R16
;chama subrotinas de configura��o
call   config_pin
call   config_tim_delay
call   config_pwm
;define constantes iniciais
clr   R16
mov   R10,R16  ; R10 � registrador dedicado a guardar intensidade do LED.
ldi   R16,0x7D
mov   R11,R16  ; R11 tempo de espera para filtro do bot�o - deboucing. Com PS de 64, 500 us s�o necess�rios 125=x7D clock de timer.
ldi   R16,0x26
mov   R12,R16   ;R12 tempo de espera para avan�ar rampa de PWM. Para cada rampa duara 10s, cada unidade do counter 2 deve levar 39ms, com PS de 64 s�o necess�rios cerca de 9843=x2673 clocks.
rjmp   check_buttom      ;!!! Comando desnecess�rio, pois ocorre uma vez s�, poderia seguir direto!!!

check_buttom:    ; SR para esperar o aperto do bot�o.
---   ---     ; Confere se o pino B4 esta apertado-low.
rjmp   check_buttom   ;se B4 estiver normal (set) volta para check_buttom.
clr    R16            ;se B4 estiver apertado (clear) segue o c�digo.
out    TCNT0,R16      ;zera o timer 0.
rjmp   buttom_delay    ;!!! Comando desnecess�rio, poderia seguir direto!!!

buttom_delay: ; Espera um tempo para saber se o bot�o realmente foi apertado - deboucing filter.
in   R16,TCNT0    ;carrega o timer 0.
---   ----     ;compara com R11.
rjmp  buttom_delay ;se diferente volta para buttom_delay.
rjmp  confirm_buttom  ;se igual vai para wait_buttom - instru��o desnecess�ria.

confirm_buttom: ; confirma de B4 ainda esta apertado.
---    ---   ; confere se B4 ainda esta apertado - low.
rjmp   check_buttom   ;se estiver normal volta para check_buttom.
rjmp   wait_buttom    ;se estiver apertado segue o c�digo - intru��o desnecess�ria.

wait_buttom:   ; espera bot�o ser solto
sbis   PINB,4   ; confere B4.
rjmp   wait_buttom  ;se ainda estiver apertado volta para wait_buttom e espera o bot�o ser solto.
rjmp   ramp_pwm   ;se estiver normal (set) segue o c�digo - instru��o desnecess�ria.

;rotina de incremento do n�vel de luminosidade
ramp_pwm:
---   ---         ; Increvementa R10 - n�vel de intensidade luminosa - duty cycle.
---   ---,---    ; envia R10 para duty cicle - comparador
---   ---,---     ; compara R10 com zero - para saber quando voltar para o inicio.
breq  check_buttom  ; se R10 = 0 volta para check_buttom
---   ---
---   ---,---    ;limpa o timer 1H
---   ---,---    ;;limpa o timer 1L
---   ---    ;Pula para wait_ramp

;rotina para esperar o tempo at� o pr�ximo incremento.
wait_ramp:
---   ---,---   ;carrega timer 1
---   ---,---     ;compara com R12
---   ---   ; se diferente volta para wait_ramp
---   ---    ; se igual segue o c�digo para ramp_pwm e increvementar novamente o DC.

;Rotinas de Configura��o

config_pin:
ldi    R16,0b00_1_0_0000
out    DDRB,R16	     ;configura PB3 com saida PWM para led.
ldi    R16,0b000_1_0000
out    PORTB,R16     ;configura porta de entrada 4 como pullup.
ret

config_tim_delay:
;configura timer 0 - delay para deboucing do bot�o
ldi    R16,0b00_00_00_00
sts    TCCR0A,R16            ;Configura modo Fast-PWM com TOP=MAX e com modo non-inverting
ldi    R16,0b00_00_0_011
sts    TCCR0B,R16            ;Configura clk com prescaler de 64.
ldi    R16,0x00
;configura timer 1
ldi    R16,0b00_00_00_00
sts    TCCR1A,R16            ;Configura modo normal
ldi    R16,0b00_0_00_011
sts    TCCR1B,R16            ;Configura clk com prescaler de 1024
ret

config_pwm:
ldi    R16,---
sts    TCCR2A,R16            ;Configura modo FPWM
---   ---,---
---   ---,---            ;Configura clk com prescaler de 256 = ~240Hz
clr   R16
---   ---,---           ;zera o duty cicle
ret