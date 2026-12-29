	;=======================================================
	;=======================================================
	; setup frame 1
	;=======================================================
	;=======================================================
setup_cc_1:
	;=============================
	jsr	common_vblank
; 9
	;================================
	; play music -- scanlines 0..10
	;================================
        ; takes 11 lines?

	lda	#1		; our bank
	jsr	do_play_music
	sta	WSYNC

	;=========================== now 11

	ldx	#37-11
	jsr	repeat_wsync

	;==================================
	; copy frame0 sprites

	lda	#<rfp2_f0_sprite0_colors
	sta	INL
	lda	#>rfp2_f0_sprite0_colors
	sta	INH

	ldx	#0				; which 256 bank

	jsr	rom_to_256_copy_108

	;============================ now 25

	;==================================
	; copy frame1 sprites

	lda	#<rfp2_f0_sprite0_colors
	sta	INL
	lda	#>rfp2_f0_sprite0_colors
	sta	INH

	ldx	#1				; which 256 bank

	jsr	rom_to_256_copy_108

	;============================ now 50

	;==================================
	; copy frame2 sprites

	lda	#<rfp2_f0_sprite0_colors
	sta	INL
	lda	#>rfp2_f0_sprite0_colors
	sta	INH

	ldx	#2				; which 256 bank

	jsr	rom_to_256_copy_108

	;============================ now 75

	;==================================
	; copy frame3 sprites

	lda	#<rfp2_f0_sprite0_colors
	sta	INL
	lda	#>rfp2_f0_sprite0_colors
	sta	INH

	ldx	#3				; which 256 bank

	jsr	rom_to_256_copy_108

	;============================ now 100



	ldx	#(191-100)
	jsr	repeat_wsync



	;=========================== now 191

	lda	#0
	sta	EFFECTL
	sta	EFFECTH
	sta	WHICH_EFFECT


	sta	WSYNC

	;=========================== now 192

	ldx	#29
	jsr	common_overscan

	; debug
;	jmp	setup_cc_1



