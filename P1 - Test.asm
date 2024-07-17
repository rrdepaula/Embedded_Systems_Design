; Configuração inicial
.org 0x0000
    rjmp main            ; Pular para o início do programa

; Definições de pinos
.equ LED_PIN = PB3      ; Pino para controle da lâmpada
.equ BUTTON_PIN = PD2   ; Pino para o botão
.equ TIMER_DELAY = 3000 ; Tempo de delay (aprox. 3 segundos)

main:
    ; Configuração dos pinos
    ldi r16, (1<<LED_PIN)        ; Configurar PB3 como saída (lâmpada)
    out DDRB, r16

    ldi r16, (1<<BUTTON_PIN)     ; Configurar PD2 como entrada (botão)
    out DDRD, r16

    ; Configuração do Timer0 para gerar delay
    ldi r16, (1<<CS02) | (1<<CS00) ; Prescaler 1024
    out TCCR0B, r16

    ; Inicializar variáveis
    clr r18                      ; Nível de luminosidade (inicialmente 0)
    clr r19                      ; Contador de botão (para temporização)

loop:
    ; Verificar se o botão está pressionado
    sbis PIND, BUTTON_PIN        ; Pino PD2 (botão) está alto? (puxado para baixo)
    rjmp button_pressed

    ; Se o botão não estiver pressionado
    rjmp loop

button_pressed:
    ; Contar o tempo de pressão do botão
    ldi r20, TIMER_DELAY         ; Configurar delay de 3 segundos
    call wait_button_release     ; Aguardar a liberação do botão
    cpi r19, TIMER_DELAY         ; Verificar se o tempo de pressão foi suficiente
    brne toggle_brightness       ; Se não, aumentar o nível de luminosidade

    ; Se o botão foi pressionado por mais de 3 segundos, desligar
    clr r18
    rjmp update_led

toggle_brightness:
    ; Aumentar nível de luminosidade
    inc r18
    cpi r18, 6                   ; Máximo nível é 5
    brlo update_led
    clr r18                      ; Reiniciar nível de luminosidade

update_led:
    ; Atualizar a intensidade da lâmpada com PWM
    mov r16, r18
    cpi r16, 0
    breq led_off
    cpi r16, 1
    brlo led_20
    cpi r16, 2
    brlo led_40
    cpi r16, 3
    brlo led_60
    cpi r16, 4
    brlo led_80
    cpi r16, 5
    brne led_100

led_off:
    ; Desligar lâmpada
    clr r16
    out PORTB, r16
    rjmp loop

led_20:
    ; 20% luminosidade
    ldi r16, 51                 ; Aproximadamente 20% do valor máximo para PWM
    out OCR0A, r16
    rjmp loop

led_40:
    ; 40% luminosidade
    ldi r16, 102                ; Aproximadamente 40% do valor máximo para PWM
    out OCR0A, r16
    rjmp loop

led_60:
    ; 60% luminosidade
    ldi r16, 153                ; Aproximadamente 60% do valor máximo para PWM
    out OCR0A, r16
    rjmp loop

led_80:
    ; 80% luminosidade
    ldi r16, 204                ; Aproximadamente 80% do valor máximo para PWM
    out OCR0A, r16
    rjmp loop

led_100:
    ; 100% luminosidade
    ldi r16, 255                ; 100% do valor máximo para PWM
    out OCR0A, r16
    rjmp loop

wait_button_release:
    ; Aguardar até que o botão seja liberado
    sbis PIND, BUTTON_PIN        ; Verificar se o botão foi liberado
    rjmp wait_button_release
    ret                         ; Retornar da sub-rotina