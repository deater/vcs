	;==========================
	; 256 to 1k copy
	;==========================
	; Y is destination address high
	; X is which 256 page
	; A is return BANK

	; 26 + 15*256 -1 + 14 = 3879/76 = 51
	;	plus overhead really 52

ram_256_to_1k_copy:
; 6
	sty	OUTH							; 3

	sta	PAGE_SAVE		; save page to return to	; 3
; 12

	sta	E7_SET_BANK7_RAM	; switch in 1k BANK7		; 4

	sta	E7_SET_256_BANK0,X					; 5
; 21
	ldy	#0							; 2
	sty	OUTL							; 3
; 26
ram_256_to_1k_copy_loop:
	lda	E7_256B_READ_ADDR,Y					; 4
	sta	(OUTL),Y						; 6
	iny								; 2
	bne	ram_256_to_1k_copy_loop					; 2/3

	ldx	PAGE_SAVE						; 3
	sta	E7_SET_BANK0,X						; 5

	rts								; 6
