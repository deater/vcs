	;=======================================================
	;=======================================================
	; setup frame 1
	;=======================================================
	;=======================================================
setup_scene_1:
	;=============================
	jsr	common_vblank
; 9
	;================================
	; play music -- scanlines 0..10
	;================================
        ; takes 11 lines?

;	lda	#0		; our bank
;	jsr	do_play_music
;	sta	WSYNC

	;=========================== now 11

	ldx	#37
	jsr	repeat_wsync

	;============================ now 0

	; load code into RAM

	lda	#<draw_routine1
	sta	INL
	lda	#>draw_routine1
	sta	INH

	ldx	#0
	jsr	rom_to_256_copy


	;=====================================
	; copy to BIG RAM page 0

	ldy	#$F0					; first page of 1k
	ldx	#0					; 256 bank 0
	txa						; return to bank0

	jsr	ram_256_to_1k_copy			; ~52 scalines


	;=====================================
	; copy to BIG RAM page 1

	ldy	#$F1					; first page of 1k
	ldx	#0					; 256 bank 0
	txa						; return to bank0

	jsr	ram_256_to_1k_copy			; ~52 scalines


	;==============================
	; copy colors to ram

	; 0

	lda	#<vmw_logo_colors0
	sta	INL
	lda	#>vmw_logo_colors0
	sta	INH

	ldx	#0
	jsr	rom_to_256_copy_108	; 25

	; 1

	lda	#<vmw_logo_colors1
	sta	INL
	lda	#>vmw_logo_colors1
	sta	INH

	ldx	#1
	jsr	rom_to_256_copy_108	; 25

	; 2

	lda	#<vmw_logo_colors2
	sta	INL
	lda	#>vmw_logo_colors2
	sta	INH

	ldx	#2
	jsr	rom_to_256_copy_108	; 25


	; 3

	lda	#<vmw_logo_colors3
	sta	INL
	lda	#>vmw_logo_colors3
	sta	INH

	ldx	#3
	jsr	rom_to_256_copy_108	; 25


	;==============================
	; copy colors

	ldx	#0		; bank0
	jsr	update_colors	; 37 frames?

	;============================ now 208

	ldx	#0
	stx	EFFECTL
	stx	EFFECTH
	stx	WHICH_EFFECT
	stx	FADE_PROGRESS

	stx	SCENE_X
	stx	SCENE_Y
	stx	SCENE_OFFSET


;	ldx	#192-154
;	jsr	repeat_wsync

	;=========================== now 192

	ldx	#16
	jsr	common_overscan

	; debug
;	jmp	setup_scene_1
