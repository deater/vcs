	;=======================================================
	;=======================================================
	; setup frame 1
	;=======================================================
	;=======================================================
setup_credits_1:
	;=============================
	jsr	common_vblank
; 9
	;================================
	; play music -- scanlines 0..10
	;================================
        ; takes 11 lines?

	lda	#5		; our bank
	jsr	do_play_music
	sta	WSYNC

	;============================ now 11
	sta	E7_SET_256_BANK1
	sta	WSYNC			; reserve room to clear stuff

	;============================ now 12

	lda	#<greets0
	sta	INL
	lda	#>greets0
	sta	INH
	ldx	#0
	jsr	rom_to_256_copy

	;============================ now 63

	lda	#<gp0
	sta	INL
	lda	#>gp0
	sta	INH
	ldx	#1
	jsr	rom_to_256_copy


	;============================ now 114

	lda	#<vid0
	sta	INL
	lda	#>vid0
	sta	INH
	ldx	#2
	jsr	rom_to_256_copy

	;============================ now 155

	lda	#<holly_data
	sta	INL
	lda	#>holly_data
	sta	INH
	ldx	#3
	jsr	rom_to_256_copy

	sta	WSYNC

	;============================ now 206

	ldx	#29
	jsr	common_overscan

	;============================ now ???

	; debug
;	jmp	setup_credits_1
