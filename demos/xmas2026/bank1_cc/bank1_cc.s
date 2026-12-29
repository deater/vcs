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


.include "frame1_init.s"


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
	; scanlines 0..17 (unused)
	;=============================

	ldx	#17
	jsr	repeat_wsync
; 8
	;================================
	; play music -- scanlines 18..28
	;================================
	; takes 11 lines, doesn't WSYNC at end?

	lda	#1		; our bank
	jsr	do_play_music
	sta	WSYNC


	;===================================
	; setup effect -- scanlines 29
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
	; init if necessary -- scanlines 30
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
	; init if necessary -- scanlines 31
	;===================================
;0
	lda	#NUSIZ_QUAD_SIZE					; 2
	sta	NUSIZ1							; 3
	lda	#NUSIZ_DOUBLE_SIZE					; 2
	sta	NUSIZ0							; 3

	sta	WSYNC


	;==============================
	; scaline 32 -- incremement frame
	;==============================
	jsr	inc_frame		; 48

	sta	WSYNC

	;=========================================
	; scanline 33: move sprite0
	;=========================================
	sta	WSYNC


	;=========================================
	; scanline 34: move sprite1
	;=========================================
	sta	WSYNC

	;================================================
	; VBLANK scanline 35/36 -- init/position sprites
	;================================================

	; various init
; 0
	lda	#$56		; medium purple				; 2
	sta	COLUP0		; set sprite0 color			; 3
	sta	COLUP1		; set sprite1 color			; 3
; 8
	lda	#$00							; 2
	sta	COLUBK		; black background			; 3
	sta	VDELP0							; 3
	sta	VDELP1		; turn off delay			; 3
; 19
	lda	#$E0							; 2
	sta	HMP1		; sprite0 fine tune			; 3
	lda	#$F0							; 2
	sta	HMP0		; sprite1 fine tune			; 3
; 29
	lda	$80		; nop3
	nop
	nop
	nop
; 39
	; want to happen at 39
	sta	RESP1		; x=??					; 3
	sta	RESP0		; x=??					; 3


	sta	WSYNC
	sta	HMOVE

	; ?????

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

;	ldx	#0

	lda	$80	; nop3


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

	;===============================
	; Set BANK for SPRITES

	txa
	pha

	lda	FRAMEL
	lsr
	lsr
	lsr
	and	#$3
	tax

	; set bank
	sta	E7_SET_256_BANK0,X

	pla
	tax


	sta	WSYNC

	;=======================================
	; line 2


	cpx	#30
	bcc	skip_sprite1
	cpy	#27
	bcs	skip_sprite1

SPRITE0_COLOR_OFFSET = 0
SPRITE0_SPRITE_OFFSET = 27
SPRITE1_COLOR_OFFSET = 54
SPRITE1_SPRITE_OFFSET = 81


	lda	E7_256B_READ_ADDR+SPRITE0_COLOR_OFFSET,Y
	sta	COLUP1
	lda	E7_256B_READ_ADDR+SPRITE1_COLOR_OFFSET,Y
	sta	COLUP0
	lda	E7_256B_READ_ADDR+SPRITE0_SPRITE_OFFSET,Y
	sta	GRP1
	lda	E7_256B_READ_ADDR+SPRITE1_SPRITE_OFFSET,Y
	sta	GRP0

	iny			;

skip_sprite1:

	sta	WSYNC

	;=======================================
	; line 3

	sta	WSYNC

	;=======================================
	; line 4

	cpx	#30
	bcc	skip_sprite2
	cpy	#27
	bcs	skip_sprite2

	lda	E7_256B_READ_ADDR+SPRITE0_COLOR_OFFSET,Y
	sta	COLUP1
	lda	E7_256B_READ_ADDR+SPRITE1_COLOR_OFFSET,Y
	sta	COLUP0
	lda	E7_256B_READ_ADDR+SPRITE0_SPRITE_OFFSET,Y
	sta	GRP1
	lda	E7_256B_READ_ADDR+SPRITE1_SPRITE_OFFSET,Y
	sta	GRP0

	iny
skip_sprite2:

	; adjust background color

	inx

	cpx	#24
	bne	no_bg_color
	lda	#$a
	sta	COLUBK

no_bg_color:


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


;========================
; bakground data
.include "ehsteve.inc"

;==========================
; frame0 data

.include "rfp2_f0_sprite0.inc"
.include "rfp2_f0_sprite1.inc"

;==========================
; frame1 data

.include "rfp2_f1_sprite0.inc"
.include "rfp2_f1_sprite1.inc"

;==========================
; frame2 data

.include "rfp2_f2_sprite0.inc"
.include "rfp2_f2_sprite1.inc"

;==========================
; frame2 data

.include "rfp2_f3_sprite0.inc"
.include "rfp2_f3_sprite1.inc"



