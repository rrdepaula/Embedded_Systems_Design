;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Fisica - UFRGS
;Prof. Milton A Tumelero
;
;Prova 1

; Enunciado
;
; Desenvolver um controle para luminosidade de uma lampada. 
; A lampada deve possuir 5 niveis distintos de luminosidade, 
; um desligado e quatro niveis com aumento gradativo. O controle do nivel
; ser� realizado por um unico botao. A cada aperto do bota aumenta um nivel de luminosidade.
; se o botao ficar apertado por aproximadamente 3 segundo a lampada desliga e o proximo aperto
; leva para o nivel de luminosidade mais baixo.
; Lembre que todas as linhas devem estar devidamente comentadas, inclusive as subrotinas.
; O programa deve ser desenvolvido sem o uso das instrucoes call (rcall e icall)

; Solucao:

; Detalhamento do Codigo
; Detalhe aqui as configuracoes de hardware a serem utilizadas, 
; portas de entrada, porta de saida, e outros perifericos a serem 
; utilizados e suas respectivas configuracoes. De uma breve descricao 
; sobre a estrutura escolhida para o desenvolvimento do programa.

; Inicio do Codigo


.include m328Pdef.inc      ; Inclui um subprograma ao codigo, que  compilado ate o fim para depois retornar ao codigo principal.
.org 0x0000                ; Define a posicao atual da memoria.

rjmp	config		;vai para SR config
---    ---
---    ---

;.org x0034   ;garande que codigo n?o sobrepoe nenhum vetor de Interrupt.

config:
;Configuração do Stacker Pointer -> Define o SP no final da memória SRAM x08ff
ldi	R16,LOW(RAMEND)    ; load low byte of RAMEND into r16 ..... ldi = load immediately
out	SPL,R16            ; store r16 in stack pointer low   ..... out = out port
ldi	R16,HIGH(RAMEND)   ; load high byte of RAMEND into r16
out	SPH,R16  

;configura constantes iniciais
clr    R16
mov    R10,R16  ; R10 - registrador dedicado a guardar intensidade do LED.
ldi    R16,0x26
mov    R12,R16   ;R12 tempo de espera para avan?ar rampa de PWM. Para cada rampa duara 10s, cada unidade do counter 2 deve levar 39ms, com PS de 64 s?o necess?rios cerca de 9843=x2673 clocks.
clr    R20       ;Define uma contante zero

;configura portas digitais B como saida - depurador
ldi    R16,0xff
out    DDRB,R16
clr    R16
out    PORTB,R16

;configura porta digital D2 - Bot?o
ldi    R16,0b0000_1_0_00
out    DDRD,R16	     ;configura PD2 com bot�o.
ldi    R16,0b0000_0_1_00
out    PORTD,R16     ;configura porta D entrada 2 como pullup.

;configura timer0 delay para deboucing
ldi    R16,0b00_00_00_00
out    TCCR0A,R16            ;Configura modo normal = delay
ldi    R16,0b00_00_0_010
out    TCCR0B,R16            ;Configura clk com prescaler de PS64 = 011 ou PS8 = 010.

;configura timer1 delay rampa PWM
ldi    R16,0b00_00_00_00
sts    TCCR1A,R16            ;Configura modo normal
ldi    R16,0b00_0_00_011
sts    TCCR1B,R16            ;Configura clk com  PS64 = 011 ou PS8 = 010

;configura timer2 pwm - comparador B - PD3
---    ---
---    ---            ;Configura modo FPWM
---    ---
---    ---            ;Configura clk com prescaler de 256 = ~240Hz = 110 ou PS32 = ~1450 Hz = 011
---    ---
---    ---             ;configura valor inicial para duty cicle
;configura interrupt INT0
---    ---
---    ---             ;configura o INT0 como falling edge
---    ---
---    ---            ;habilita o interrupt in INT0
---    ---            ;habilita o global interrupt

;inicia loop de espera bot?o
wait_interrupt:    ; SR para esperar o aperto do bot?o.
nop     ; Confere o pino B4.
rjmp   wait_interrupt   ;se B4 estiver normal (set) volta para check_buttom.

ISR_ext_int0:      ;interrupt com INT0 em falling edge
---    ---
---    ---         ; limpa timer0
rjmp   buttom_debouncig  

buttom_debouncig: ; Espera um tempo para saber se o bot?o realmente foi apertado - deboucing filter - falling edge.
;espera um tempo de deboucing
in    R16,TCNT0    ;carrega o timer 0.
cpi   R16,0x7D     ;tempo de espera para filtro do bot?o - deboucing. Com PS de 64, 500 us s?o necess?rios 125=x7D clock de timer
brne  buttom_debouncig ;se diferente volta para buttom_delay.
;confirma se botao ainda esta apertado
sbic   PIND,2   ; confere D2.
reti   ;se estiver normal volta para wait_interrupt.
rjmp   ramp_pwm

ramp_pwm:
---    ---         ; Increvementa R10 - n?vel de intensidade luminosa - duty cycle.
---    ---    ; envia R10 para duty cicle - comparador
;depurador
out    PORTB,R10
;depurador
---    ---     ; compara R10 com zero - para saber quando voltar para o inicio.
---    ---
---    ---  ; se R10 = 0 volta para check_buttom
---    ---           
---    ---    ;limpa o timer 1H
---    ---     ;limpa o timer 1L
---    ---

wait_ramp:
---    ---
---    ---   ;carrega timer 1
---    ---     ;compara com R12
---    ---     ; se igual segue o c?digo para ramp_pwm e increvementar novamente o DC.
rjmp   wait_ramp   ; se diferente volta para wait_ramp   