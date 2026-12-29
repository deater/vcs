; credits for demo

; by Vince `deater` Weaver <vince@deater.net>

.include "../../../vcs.inc"

.include "../zp.inc"

.include "../common_routines.inc"
.include "../timing.inc"



do_credits:

; init frame1

.include "frame1_init.s"


start_credits:

	;=================
	; start VBLANK
	;=================
	; this code takes 4 scanlines, it does a WSYNC soon after
	;       to ensure 3 scanlines total
	; this means it's really stealing one of the previous frame's lines

	jsr	common_vblank

; 9
	; now 9 cycles in

	;=============================
	; 37 lines of vertical blank
	;=============================

	ldx	#24
	jsr	repeat_wsync

	;================================
	; play music -- scanlines 25..35
	;================================
        ; takes 11 lines?

	lda	#5		; our bank
	jsr	do_play_music

	;===================
	; now scanline 35
	;===================
	; center the sprite position
	; needs to be right after a WSYNC
; 0
	jsr	inc_frame

	lda	FRAMEH			; pick which credits
	and	#$3
	tax
	sta	E7_SET_256_BANK0,X

	sta	WSYNC

	;=======================
	; scanline 36

	sta	WSYNC

	;=======================
	; scanline 37 -- config
; 0
	ldy	#0							; 2
	ldx	#0							; 2
	stx	GRP0							; 3
	stx	GRP1							; 3
	stx	CTRLPF		; unreflect playfield
	stx	COLUBK		; background color			; 3
	stx	COLUPF		; playfield color

;	ldx	#0							; 2
	stx	REFP1			; don't reflect sprite1		; 3

	stx	VBLANK			; turn on beam			; 3

	jmp	some_align
.align $100
some_align:
	sta	WSYNC

	;=============================================
	;=============================================
	; draw top credits
	;=============================================
	;=============================================
	; 42

	;===========================
	; scanline 0 -- configure
	;===========================
	; configure 48-pixel sprite code

	lda	#$00		; black					; 2
	sta	COLUPF		; playfield color			; 3
	sta	GRP0		; turn off sprites			; 3
	sta	GRP1		;					; 3
	sta	PF0		; turn off playfield so don't collide	; 3
	sta	PF1		;					; 3
	sta	PF2		;					; 3
	sta	SPRITE_OFFSET

; 22
	; set color

	lda	#$0E		; bright white				; 2
	sta	COLUP0		; set sprite color			; 3
	sta	COLUP1		; set sprite color			; 3
; 31
	; set to be 48 adjacent pixels

	lda	#NUSIZ_THREE_COPIES_CLOSE				; 2
	sta	NUSIZ0							; 3
	sta	NUSIZ1							; 3
; 39
	; turn on delay

	lda	#1							; 2
	sta	VDELP0							; 3
	sta	VDELP1							; 3
; 47

	sta	WSYNC							; 3

	;====================================
	; now scanline 1 -- center sprite
	;====================================
	; center the sprite position
	; needs to be right after a WSYNC
; 0
	; to center exactly would want sprite0 at
	;	CPU cycle 41.3
	; and sprite1 at
	;	GPU cycle 44

	ldx	#0		; sprite 0 display nothing		; 2
	stx	GRP0		;					; 3

	ldx	#6h		;					; 2
; 7

tpad_x:
	dex			;					; 2
	bne	tpad_x		;					; 2/3
	; for X delays (5*X)-1
	; so in this case, 29
; 36
	; beam is at proper place
	sta	RESP0							; 3
	; 39 (GPU=??, want ??) +?
; 39
	sta	RESP1							; 3
	; 42 (GPU=??, want ??) +?
; 42

	lda	#$E0		; opposite what you'd think		; 2
	sta	HMP0							; 3
	lda	#$F0							; 2
	sta	HMP1							; 3
; 52
	sta	WSYNC
; 0
	sta	HMOVE		; adjust fine tune, must be after WSYNC
; 3


	;===================
	; now scanline 2
	;===================

	ldx	SPRITE_OFFSET	; restore sprite offset

	sta	WSYNC

	;==========================
	; now scanline 3+(0..41)
	;==========================

title_spriteloop:
; 0
	lda	$1900,X			; load sprite0 data		; 4+
	sta	GRP0			; 0->[GRP0] [GRP1 (?)]->GRP1	; 3
; 7
	lda	$192A,X			; load sprite1 data		; 4+
	sta	GRP1			; 1->[GRP1], [GRP0 (0)]-->GRP0	; 3
; 14
	lda	$1954,X			; load sprite2 data		; 4+
	sta	GRP0			; 2->[GRP0], [GRP1 (1)]-->GRP1	; 3
; 21

	lda	$19D2,X			; sprite5			; 4+
	sta	TEMP1			; save for later		; 3
; 28
	lda	$19A8,X			; sprite4			; 4+
	tay				; save in Y			; 2
; 34
	lda	$197E,X			; sprite3			; 4+
	ldx	TEMP1			; restore saved value		; 3
; 41

	sta	GRP1			; 3->[GRP1], [GRP0 (2)]-->GRP0	; 3
	; (need this to be 44 .. 46)
; 44
	sty	GRP0			; 4->[GRP0], [GRP1 (3)]-->GRP1	; 3
	; (need this to be 47 .. 49)
; 47
	stx	GRP1			; 5->[GRP1], [GRP0 (4)]-->GRP0	; 3
	; (need this to be 50 .. 51)
; 50
	sty	GRP0			; ?->[GRP0], [GRP1 (5)]-->GRP1 	; 3
	; (need this to be 52 .. 54)
; 53

	inc	SPRITE_OFFSET						; 5
	ldx	SPRITE_OFFSET						; 3
; 61

	lda	credits_colors,X	; 4
	sta	COLUP0			; 3
	sta	COLUP1			; 3

; 71
	cpx	#42							; 2
; 73
	bne	title_spriteloop					; 2/3
	; 76  (goal is 76)


; 75
	;=========================
	; done drawing line
	; 3+(42)

	ldy	#0		; clear out sprite data			; 2
	sty	GRP1							; 3
	sty	GRP0							; 3
	sty	GRP1							; 3

	lda	#$0		; end the black window
	sta	PF2

	sta	WSYNC

	;===============================================================
	;===============================================================
	; scanline 46 -- padding
	;===============================================================
	;===============================================================

	; 20 padding between

	ldx	#20
	jsr	repeat_wsync


	;===============================================================
	;===============================================================
	;===============================================================
	;===============================================================
	; draw mirror
	;===============================================================
	;===============================================================
	;===============================================================
	;===============================================================


	;===========================
	; scanline 0 -- configure
	;===========================
	; configure 48-pixel sprite code

	lda	#$06			; reflection is darker
	sta	COLUP0
	sta	COLUP1

	; make playfield black

	lda	FRAMEL
	lsr
	lsr
	lsr
	and	#1
	clc
	adc	#40							; 2
	sta	SPRITE_OFFSET
; 39
	; turn on delay

	lda	#1							; 2
	sta	VDELP0							; 3
	sta	VDELP1							; 3
; 47
	sta	WSYNC							; 3



	;===================
	; now scanline 2
	;===================


	ldx	SPRITE_OFFSET	; restore sprite offset

	sta	WSYNC

	;==========================
	; now scanline 3+(0..41)
	;==========================

mirror_spriteloop:

; 0
	lda	$1900,X			; load sprite0 data		; 4+
	sta	GRP0			; 0->[GRP0] [GRP1 (?)]->GRP1	; 3
; 7
	lda	$192A,X			; load sprite1 data		; 4+
	sta	GRP1			; 1->[GRP1], [GRP0 (0)]-->GRP0	; 3
; 14
	lda	$1954,X			; load sprite2 data		; 4+
	sta	GRP0			; 2->[GRP0], [GRP1 (1)]-->GRP1	; 3
; 21

	lda	$19D2,X			; sprite5			; 4+
	sta	TEMP1			; save for later		; 3
; 28
	lda	$19A8,X			; sprite4			; 4+
	tay				; save in Y			; 2
; 34
	lda	$197E,X			; sprite3			; 4+
	ldx	TEMP1			; restore saved value		; 3
; 41

	sta	GRP1			; 3->[GRP1], [GRP0 (2)]-->GRP0	; 3
	; (need this to be 44 .. 46)
; 44
	sty	GRP0			; 4->[GRP0], [GRP1 (3)]-->GRP1	; 3
	; (need this to be 47 .. 49)
; 47
	stx	GRP1			; 5->[GRP1], [GRP0 (4)]-->GRP0	; 3
	; (need this to be 50 .. 51)
; 50
	sty	GRP0			; ?->[GRP0], [GRP1 (5)]-->GRP1 	; 3
	; (need this to be 52 .. 54)
; 53

	ldx	SPRITE_OFFSET						; 3

	lda	credits_colors,X
	sta	COLUP0
	sta	COLUP1

;	nop
;	nop
;	nop
;	nop
;	nop

; 63

	dex								; 2
	dex								; 2
	stx	SPRITE_OFFSET						; 3
; 73

	bpl	mirror_spriteloop					; 2/3
	; 76  (goal is 76)


; 75
	;=========================
	; done drawing line
	; 3+(42)

	ldy	#0		; clear out sprite data			; 2
	sty	GRP1							; 3
	sty	GRP0							; 3
	sty	GRP1							; 3

	lda	#$0		; end the black window
	sta	PF2

	sta	WSYNC



	;=============================
	; draw bottom lines

	; 42+3=credits
	; 20  = padding
	; 21+3= reflection
	; 70=parallax

	ldx	#(192-45-20-25-81)
	jsr	repeat_wsync

; 14 cycles after?

	;====================================================
	;====================================================
	; draw hot jones
	;====================================================
	;====================================================
	;	that's so much jones
	;		81 cycles
.include "hot_jones.s"


done_loop:

; 75

	;==========================
	;==========================
	; overscan
	;==========================
	;==========================

	ldx	#29
	jsr	common_overscan


	lda	FRAMEL
	cmp	#CREDITS_TIME_L
	bne	not_done_credits
	lda	FRAMEH
	cmp	#CREDITS_TIME_H
	beq	done_credits

not_done_credits:

	jmp	start_credits

done_credits:

	rts


.align $100

gp_data:
	.include "gp.inc"
vid_data:
	.include "vid.inc"
greets_data:
	.include "greets.inc"
holly_data:
	.include "holly.inc"

	.include "hot_jones_pf.inc"
	.include "hot_jones_overlay.inc"

	.include "sprinkles.inc"

; credits colors
credits_colors:
.byte	$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E	; 0	; 14 = $0e = white
.byte	$0E,$0E				; 8
.byte	$C8,$C8,$C8,$C8,$C8,$C8		; 10
.byte	$C8,$C8,$C8,$C8			; 16
.byte	$C8,$C8,$C8,$C8			; 20	; 200 = $C8= light green
.byte	$C8,$C8				; 24
;
.byte	$46,$46,$46,$46,$46,$46		; 26	; 70 = $46 = light red
.byte	$46,$46,$46,$46,$46,$46		; 32
.byte	$46,$46,$46,$46			; 40
