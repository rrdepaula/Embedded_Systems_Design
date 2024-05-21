;Projeto de Sistemas Embarcados - FIS01237
;Instituto de Fisica - UFRGS
;Prof. Milton A Tumelero
;
;Atividade 3c: Acesso as Portas Digitais
;
;Nesta atividade o objetivo ler um numero de
;5 bits na porta B e outro na porta C, soma-los
;e apresentar o resultado na porta D, utilizando 6 LEDs. 
;Nas portas B e C usar jumpers para
;definir os bits. Programar um botĂŁo para iniciar a soma.


.include m328Pdef.inc
.org 0x00

rjmp	config		;vai para SR config


start:
in	R16,PINB		;Carrega numero em Porta B no R16
------			;Carrega numero em porta C no R17
cbr R16,0b11100000 	;Limpa bit 7:5 de R16 (Porta B) para nao 					participar da soma
------			;Limpa bit 5 de R17 (Porta C) para nĂŁo 					participar da soma
------			;Soma os dois numeros
lsl R17     		;realiza dois deslocamentos para a 						esquerda para apresentar o resultado nos 					pinos 2:7 da porta D
lsl R17
------			;Carrega a porta D com o numero em R17
rjmp	wait			;vai para SR wait

	
wait:				;espera comando para iniciar soma
------			;pula proxima se um low for dados na porta 				B pino 5
------			;reinicia a SR wait
------			;inicia a soma na SR start


config:      		;configuras as portas IO
------			;limpa R16
out	DDRB,R16		;configura porta B como entrada
------			;configura porta C como entrada
------			;seta R16
------			;configura porta D como saida
out	PORTB,R16		;ativa pull-up em porta B
------			;ativa pull-up em porta C
clr	R16			;limpa R16	
------			;limpa a porta D para saĂida.
rjmp          wait