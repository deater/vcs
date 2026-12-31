	;=======================================================
	;=======================================================
	; setup frame 1
	;=======================================================
	;=======================================================
setup_title_1:
	;=============================
	jsr	common_vblank
; 9

	;============================ now 0

	; load code into RAM

	lda	#<draw_routine1
	sta	INL
	lda	#>draw_routine1
	sta	INH

	ldx	#0
	jsr	rom_to_256_copy

	;============================ now 51

	;=====================================
	; copy to BIG RAM page 0

	ldy	#$F0					; first page of 1k
	ldx	#0					; 256 bank 0
	txa						; return to bank0

	jsr	ram_256_to_1k_copy			; ~52 scalines

	;============================ now 103

	;=====================================
	; copy to BIG RAM page 1

	ldy	#$F1					; first page of 1k
	ldx	#0					; 256 bank 0
	txa						; return to bank0

	jsr	ram_256_to_1k_copy			; ~52 scalines

	;============================ now 155

	ldx	#76
	jsr	repeat_wsync


	;=========================== now 192

	ldx	#29
	jsr	common_overscan

	; debug
;	jmp	setup_title_1
