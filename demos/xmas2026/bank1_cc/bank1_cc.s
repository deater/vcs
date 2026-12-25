; Ready for Primetime

.include "../../../vcs.inc"

; zero page addresses

.include "../zp.inc"

.include "../common_routines.inc"
.include "../timing.inc"

	;=======================
        ; cuppin cake screen
        ;=======================
do_cc:


;.include "frame1_init.s"


cc_effect:

	;====================================
	; start VBLANK
	;====================================
	; this code takes 4 scanlines, it does a WSYNC soon after
	;       to ensure 3 scanlines total
	; this means it's really stealing one of the previous frame's lines

	jsr	common_vblank

; 9
	;====================================
	;====================================
	;====================================
	; 37 lines of VBLANK
	;====================================
	;====================================
	;====================================

	;=============================
	; scanlines 0..11 (unused)
	;=============================

	ldx	#12
	jsr	repeat_wsync
; 8
	;================================
	; play music -- scanlines 12..22
	;================================
	; takes 11 lines, doesn't WSYNC at end?

	lda	#1		; our bank
	jsr	do_play_music
	sta	WSYNC


	;===================================
	; setup effect -- scanlines 23
	;===================================
	; switch effects as needed

.if 0
	ldx	WHICH_EFFECT						; 3
	lda	next_effect_l,X						; 4
	cmp	EFFECTL							; 3
	bne	same_effect						; 2/3
; 23
	lda	next_effect_h,X						; 4
	cmp	EFFECTH							; 3
	bne	same_effect						; 2/3
; 32
	inc	WHICH_EFFECT						; 5
; 37

	; start moving

	lda	WHICH_EFFECT
	cmp	#3
	bne	dont_reset_xadd

	dec	SPRITE0_XADD						; 5
	dec	SPRITE0_YADD						; 5
	dec	SPRITE1_XADD						; 5
dont_reset_xadd:

same_effect:

;	lda	EFFECTH
;	cmp	#5
;	bcs	skip_update_effect
;	sta	WHICH_EFFECT
;skip_update_effect:
.endif
	sta	WSYNC

	;===================================
	; init if necessary -- scanlines 24
	;===================================
.if 0
; 0
	ldx	WHICH_EFFECT						; 3
; 3

	; update start location

	lda	sprite0_x_data,X					; 4
	bmi	dont_change_location
	sta	SPRITE0_X						; 3
	lda	sprite0_y_data,X					; 4
	sta	SPRITE0_Y						; 3
	lda	sprite1_x_data,X					; 4
	sta	SPRITE1_X						; 3
	lda	sprite1_y_data,X					; 4
	sta	SPRITE1_Y						; 3
dont_change_location:
;  31

	; adjust sprite height

	lda	sprite_height_data,X					; 4
	sta	SPRITE_HEIGHT						; 3
; 59
.endif
	sta	WSYNC

	;===================================
	; init if necessary -- scanlines 25
	;===================================
.if 0
; 0
	lda	sprite_nusiz_data,X					; 4
	sta	NUSIZ0							; 3
	sta	NUSIZ1							; 3
; 10

	lda	sprite0_bounce_high_data,X
	sta	BOUNCE_SPRITE0_HIGH
	lda	sprite1_bounce_high_data,X
	sta	BOUNCE_SPRITE1_HIGH

;	lda	#CTRLPF_PFP			; behind		; 2
	lda	#0
	sta	CTRLPF							; 3
; 15
.endif
	sta	WSYNC


	;==============================
	; scaline 26 -- incremement frame
	;==============================
	jsr	inc_frame		; 48


	sta	WSYNC

	;============]============================
	; scanline 27/28/29: set SPRITE0_X
	;=========================================

	lda	SPRITE0_X
	ldx	#0		; sprite0
	jsr	set_pos_x	; takes 3 scanlines

; 6

	;============]============================
	; scanline 30/31/32: set SPRITE1_X
	;=========================================

	lda	SPRITE1_X
	ldx	#1		; sprite1
	jsr	set_pos_x

; 6



	;=========================================
	; scanline 33: move sprite0
	;=========================================
.if 0

; 6
	lda	SPRITE0_XADD						; 3
; 9
	; XADD in A
	clc								; 2
	adc	SPRITE0_X						; 3
	sta	SPRITE0_X						; 3
	cmp	BOUNCE_SPRITE0_HIGH					; 3
	bcs	sprite0_invert_x	; bge				; 2/3
	cmp	#BOUNCE_SPRITE0_LOW					; 2
	bcs	done_sprite0_x		; bge				; 2/3
								;============
								; 17 worst
sprite0_invert_x:
; 25
	lda	SPRITE0_XADD						; 3
	eor	#$FF							; 2
	tay								; 2
	iny								; 2
	sty	SPRITE0_XADD						; 3
; 37

done_sprite0_x:

	lda	SPRITE0_YADD						; 3
; 40
	clc								; 2
	adc	SPRITE0_Y						; 3
	sta	SPRITE0_Y						; 3
	cmp	#164							; 2

	bcs	sprite0_invert_y	; bge				; 2/3
	cmp	#8							; 2
	bcs	done_sprite0_y		; bge				; 2/3
								;============
								; 16 worst

sprite0_invert_y:
; 56
	lda	SPRITE0_YADD						; 3
	eor	#$FF							; 2
	tay								; 2
	iny								; 2
	sty	SPRITE0_YADD						; 3

	; make so goes behind playfield?

;	lda	#CTRLPF_PFP
;	sta	CTRLPF

; 68
done_sprite0_y:
.endif
	sta	WSYNC


	;=========================================
	; scanline 34: move sprite1
	;=========================================
.if 0
; 0
	lda	SPRITE1_XADD						; 3
	clc								; 2
	adc	SPRITE1_X						; 3
	sta	SPRITE1_X						; 3
	cmp	BOUNCE_SPRITE1_HIGH					; 3
	bcs	sprite1_invert_x	; bge				; 2/3
	cmp	#BOUNCE_SPRITE1_LOW					; 2
	bcs	done_sprite1_x		; bge				; 2/3
								;============
								; 19 worst

sprite1_invert_x:
; 18
	lda	SPRITE1_XADD						; 3
	eor	#$FF							; 2
	clc								; 2
	adc	#1							; 2
	sta	SPRITE1_XADD						; 3
; 30

done_sprite1_x:

	; TODO: change color?
.endif
	sta	WSYNC
	sta	HMOVE		; finalize fine adjust

	;================================================
	; VBLANK scanline 35/36 -- init sprites
	;================================================

	; various init

	lda	#$56		; medium purple				; 2
	sta	COLUP0		; set sprite0 color			; 3
	sta	COLUP1		; set sprite1 color			; 3

	lda	#$00							; 2
	sta	COLUBK		; black background			; 3
	sta	VDELP0							; 3
	sta	VDELP1		; turn off delay			; 3

	; reflect sprite 1

	lda	#$8							; 2
	sta	REFP1							; 3

	sta	WSYNC
	sta	WSYNC

	;=================================
	; VBLANK scanline 37
	;=================================
; 0

	lda	#0							; 2
	sta	GRP0			; sprite 1			; 3
	sta	GRP1			; sprite 2			; 3
	sta	COLUPF			; fg, black			; 3
	sta	COLUBK			; bg, black			; 3

	; reflect playfield
	lda	#CTRLPF_REF
	sta	CTRLPF

; 29

; 34
	ldy	#0							; 2
	ldx	#0							; 2
	txa			; needed so top line is black		; 2
; 40

	stx	VBLANK                  ; turn on beam			; 3

	sta	WSYNC							; 3
; 67



	;========================================================
	;========================================================
	; kernel
	;========================================================
	;========================================================
	; 192 scanlines

	;=================================================

	ldx	#0

cc_pf_loop:
; 3
	lda	es_top_colors,X	;					; 4
	sta	COLUPF		; set playfield color			; 3
; 10

	;=========================================
	; must write PF0 before CPU 22 [GPU 68]
	lda	es_top_playfield0_left,X				; 4
	sta	PF0				;			; 3
; 17

	;=========================================
	; must write PF1 before CPU 28 [GPU 84]
	lda	es_top_playfield1_left,X				; 4
	sta	PF1							; 3
; 24

	;=========================================
	; must write PF2 before CPU 38 [GPU 116]
	lda	es_top_playfield2_left,X	;			4
	sta	PF2				;			3
; 31



	sta	WSYNC

	;=======================================
	; line 2


	sta	WSYNC

	;=======================================
	; line 3

	sta	WSYNC

	;=======================================
	; line 4

	inx


	cpx	#24
	bne	no_bg_color
	lda	#$a
	sta	COLUBK

no_bg_color:

	; x already /4

;	txa
;	lsr
;	lsr
;	lsr
;	tay
;	lda	bg_colors,Y
;	sta	COLUBK



	cpx	#48
	sta	WSYNC
	bne	cc_pf_loop

done_cc_pf_loop:



	;=============================================
	;=============================================
	; overscan (30 scanlines)
	;=============================================
	;=============================================

	ldx	#29
	jsr	common_overscan						; 10

; 10
	lda	FRAMEL							; 3
	cmp	#CC_TIME_L						; 2
	bne	not_done_cc						; 2/3
; 17
	lda	FRAMEH							; 3
	cmp	#CC_TIME_H						; 2
	beq	done_cc							; 2/3

; 18 / 24
not_done_cc:
	jmp	cc_effect

; 25
done_cc:
	rts
; 31



bg_colors:	; 0..96=0, 96..128=a 128+=c
		; /32 = 0..3, 4 5
	.byte	0,0,0, $a, $c,$c



.include "ehsteve.inc"
