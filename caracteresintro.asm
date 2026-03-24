.area PROG (ABS) ;lo ponemos siempre

;DEFINICION DE CONSTANTES (variables, mas bien direcciones de memoria de que vamos a utilizar

fin .equ	 0xFF01
teclado .equ 0xFF02
pantalla .equ 0xFF00
pilaU .equ 0xFF00


	.org 0x100
	.globl programa

programa: 
	ldu #pilaU

bucle_lectura:
	lda teclado
	cmpa #'\n
	beq bucle_salida
	pshu a
	bra bucle_lectura

bucle_salida:
	cmpu #pilaU
	beq bucle_salir
	pulu a
	sta pantalla
	bra bucle_salida

bucle_salir:
	lda #'\n
	sta pantalla
	acabar: clra
		sta fin
		.org 0xFFFE
		.word programa