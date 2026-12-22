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

	;============================ now 121

	lda	#<greets0
	sta	INL
	lda	#>greets0
	sta	INH
	ldx	#0
	jsr	rom_to_256_copy

	;============================ now 121

	lda	#<gp0
	sta	INL
	lda	#>gp0
	sta	INH
	ldx	#1
	jsr	rom_to_256_copy


	;============================ now 121

	lda	#<vid0
	sta	INL
	lda	#>vid0
	sta	INH
	ldx	#2
	jsr	rom_to_256_copy

	;============================ now 121

	lda	#<random_data
	sta	INL
	lda	#>random_data
	sta	INH
	ldx	#3
	jsr	rom_to_256_copy


	;============================ now 171


	; 4 from VSYNC
	; 11 from MUSIC
	; 34 for clear
	; 25*3 for strings
	; 50 for rom cpy

	ldx	#(41+192)-(171)-8
	jsr	repeat_wsync

	;=========================== now 192

	ldx	#29
	jsr	common_overscan

	; debug
;	jmp	setup_credits_1
