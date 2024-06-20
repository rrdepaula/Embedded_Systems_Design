           	; Projeto de Sistemas Embarcados - FIS01237
           	; Instituto de Física - UFRGS
           	; Prof. Milton A Tumelero

           	; Atividade 2: Sequencia de Fibonacci                               ;
           	; O Código desta atividade gera a sequencia de Fibonacci, F(i)=F(i-1)+F(i-2) e guarda em unidades de 2bytes da mram (2x8bits)  ;



			; Comentarios apos ; nao sao interpretados pelo compilador
			; Preencha os comentários de cada instrução para depurar o código abaixo.

          	; Definicoes e diretivas

.def f1h = R16   ; 
.def f1l = R17   ; 
.def f2h = R18   ; 
.def f2l = R19   ; 
.def varl = R20  ;
.def varh = R21  ;

.include "m328Pdef.inc"
.cseg
.org 0x0000

;

ldi		f2h,0x00	;
ldi		f2l,0x00	;
ldi		f1h,0x00	;
ldi		f1l,0x01	;
ldi  	varl,0x02   ;
ldi  	varh,0x00   ;
ldi   	YH,0x01     ;
ldi   	YL,0x00     ;
sts		0x0100,f2h	;
sts		0x0101,f2l	;
sts		0x0102,f1h	;
sts		0x0103,f1l	;

;

SOMA:	add		f1l,f2l		; 
	   	adc		f1h,f2h		; 
		std		Y+4,f1h		; 
	   	std		Y+5,f1l		; 
        ldd		f2h,Y+2  	; 
        ldd     f2l,Y+3   	; 
        BRCS	FIM			; 
		add   YL,R20 		; 
		adc   YH,R21 		; 
		rjmp	SOMA		; 
		
FIM:	nop					; 
		rjmp	FIM
		