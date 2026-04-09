@ Gli arm cortex M4 hanno una vector table, una sorta di array di puntatori che determinano a che punto del codice devono saltare quando avvengono alcuni eventi
@ uno di questi è quello al reset ed è quello che va impostato per far partire il programma.
@ .section definisce una sezione, "a" specifica che va scritta in memoria e @progbits che contiene dati.
@ dentro questa sezione ordinate ci sono le .word che sono interi a 32 bit ( 4 bytes ), il loro indirizzo sarà incrementale e relativo a quello della sezione
@ per indirizzi vedi register boundary address e per ognuni sottosezione vedi offset
@ led su PC13
 
.syntax unified
.cpu cortex-m4
.fpu softvfp
.thumb

.extern StackAddress
 
.section VectorTable, "ax", %progbits	
	.word	 StackAddress 							@ indirizzo dello stack
	.word 	 Main 		          					@ indirizzo a cui saltare all'avvio
	
	.thumb_func 									@ importante prima di ogni simbolo a cui saltare perchè imposta l'indirizzo secondo thumb, altrimenti non funziona neanche il salto dalla vector table
	Main:
		MOVW	R0,	#0x3800							
		MOVT	R0,	#0x4002							@ indirizzo RCC
		MOVW	R1, #0x0002							
		MOVT	R1, #0x0000							@ maschera per testare il bit 1 in R1
		
		.thumb_func 
		WaitHSI:
			LDR		R2, [R0]						@ leggo RCC e metto in R2
			TST		R2, R1							@ fa AND tra R2 e R1 ma non salva il risultato, aggiorna solo le flag interne
			BEQ		WaitHSI							@ comando B ( salto ) con suffisso ( condizione ) EQ che significa flag Z settata ( risultato op = 0 )
			
		MOVW    R0,	#0x3830							
		MOVT	R0,	#0x4002							@ indirizzo RCC_AHB1ENR 
		LDR		R1, [R0]							@ leggo RCC_AHB1ENR 
		MOVW	R2, #1
		LSL		R2, R2,		#2
		ORR		R1, R1, 	R2			 			@ setto bit 2
		STR		R1, [R0]							@ scrivo R1 in RCC_AHB1ENR ( clock GPIOC attivo )
		
		MOVW	R0,	#0x0800
		MOVT	R0,	#0x4002							@ indirizzo del MODER 
		LDR		R1, [R0]							@ leggo il MODER 
		MOV		R2, #1
		LSL		R2, R2,		#27
		BIC		R1, R1, 	R2			 			@ azzero bit 27 R1
		MOV		R2, #1
		LSL		R2, R2,		#26
		ORR		R1, R1, 	R2						@ setto bit 26 R1
		STR		R1, [R0]							@ scrivo R1 in MODER ( output )
				
		
		MOVW	R0,	#0x0808
		MOVT	R0,	#0x4002							@ indirizzo del OSPEEDR 
		LDR		R1, [R0]							@ leggo OSPEEDR 
		MOV		R2, #1
		LSL		R2, R2,		#27
		ORR		R1, R1, 	R2			 			@ setto bit 27 R1
		MOV		R2, #1
		LSL		R2, R2,		#26
		ORR		R1, R1, 	R2						@ setto bit 26 R1
		STR		R1, [R0]							@ scrivo R1 in OSPEEDR ( alta velocità )
		
		MOVW	R0,	#0x0818			 
		MOVT	R0,	#0x4002							@ indirizzo del BSRR
		
		MOVW	R1, #1
		LSL		R1, R1, 	#13						@ maschera alto PC13
								
		MOVW	R2, #1
		LSL		R2, R2, 	#29						@ maschera basso PC13
		
		.thumb_func 	
		MainLoop: 
			STR		R1, [R0]				
			STR		R2, [R0]		
			B 		MainLoop
