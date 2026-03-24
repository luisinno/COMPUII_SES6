.area PROG (ABS) ;lo ponemos siempre

;DEFINICION DE CONSTANTES (variables, mas bien direcciones de memoria de que vamos a utilizar

fin .equ	 0xFF01
teclado .equ 0xFF02
pantalla .equ 0xFF00
pilaU .equ 0xF000

programa:
	ldu #pilaU
bucle_lectura:
	lda teclado
	cmpa #'\n
	beq bucle_salir
	cmpa #'(
	beq add_pila
	cmpa #'{
	beq add_pila
	cmpa #'[
	beq add_pila

	cmpa #')
	beq busca_pila1
	cmpa #'}
	beq busca_pila2
	cmpa #']
	beq busca_pila3

	bra bucle_lectura

add_pila:
	pshu a
	bra bucle_lectura

busca_pila1:
	cmpu #pilaU
	beq Termina_MAL
	pulu a
	cmpa #')
	bne Termina_MAL
	bra bucle_lectura
busca_pila2:
	cmpu #pilaU
	beq Termina_MAL
	pulu a
	cmpa #'}
	bne Termina_MAL
	bra bucle_lectura
busca_pila3:
	cmpu #pilaU
	beq Termina_MAL
	pulu a
	cmpa #']
	bne Termina_MAL
	bra bucle_lectura

bucle_salir:
	cmpu #pilaU
	bne Termina_MAL
	;BIEN
	lda #'B
	sta pantalla
	sta #'\n
	sta pantalla
	sta #'\n
	sta pantalla
	sta #'\n
	sta pantalla
	bra acabar
Termina_MAL:

	sta #'\M
	sta pantalla
	sta #'\M
	sta pantalla
	sta #'\M
	sta pantalla
	bra acabar

acabar: clra 
	sta fin
	.org 0xFFFE
	.word programa