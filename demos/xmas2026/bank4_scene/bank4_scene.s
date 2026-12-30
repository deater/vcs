; winter scene

.include "../../../vcs.inc"

; zero page addresses

.include "../zp.inc"

.include "../common_routines.inc"
.include "../timing.inc"


line1 = $1900
line2 = $1932
line3 = $1964
line4 = $1996
line5 = $19C8

	;=======================
        ; winter scene
        ;=======================
do_scene:

.include "frame1_init.s"

	;==========================
	; scene screen
	;==========================
	; ideally VBLANK=2 (beam off)
	; takes 4 scanlines total

start_scene:


	;=================
	; start VBLANK
	;=================
	; want to come in 1 scanline down
	; as this finishes old then does 3 for VSYNC

	jsr	common_vblank

; 9

	;=============================
	; 37 lines of vertical blank
	;=============================

        ldx     #22
	jsr	repeat_wsync

	;================================
	; play music -- scanlines 22..32
	;================================
	; takes 11 lines?

	lda	#4		; our bank
	jsr	do_play_music

	;====================
	; now in scanline 33
	;====================
	; increment frame counters

	jsr	inc_frame	; 48
        sta     WSYNC

	;====================
	; now in scanline 34
	;====================
	; switch effects as needed

	ldx	WHICH_EFFECT                                            ; 3
	lda	next_effect_l,X                                         ; 4
	cmp	EFFECTL                                                 ; 3
	bne	same_effect                                             ; 2/3

	lda	next_effect_h,X                                         ; 4
	cmp	EFFECTH                                                 ; 3
	bne	same_effect                                             ; 2/3

	inc	WHICH_EFFECT                                            ; 5
same_effect:
	sta	WSYNC


	;====================
	; now in scanline 35
	;====================
	; set up sierpinski


	lda	FRAMEL
	lsr
	lsr
	lsr

	sta	YY

;	lda	FRAMEH
;	sta	EXTRACOL

	lda	FRAMEL
	asl
	lda	FRAMEH
	rol
	sta	EXTRACOL

        sta     WSYNC

	;====================
	; now in scanline 36
	;====================
	; setup playfield

	lda	#CTRLPF_REF			; reflecting playfield
	sta	CTRLPF

	lda	#$1e				; clolor yellow?
	sta	COLUPF

	lda	#$C0				; to fit above
	sta	PF0
	lda	#$ff
	sta	PF2
	sta	PF1

	lda	#$0
	sta	COLUBK

	; set up missiles?

;	lda	#NUSIZ_MISSILE_WIDTH_8
;	sta	NUSIZ0
;	sta	NUSIZ1

        sta     WSYNC

	;====================
	; now in scanline 37
	;====================

	ldx	#192

	lda	#0
	sta	COLUPF
	sta	VBLANK				; turn off VBLANK

        sta     WSYNC


	;======================================
	; playfield
	;======================================

	ldx	#15
	jsr	repeat_wsync


	sta	WSYNC

	; 20 blocks tall, each 8 lines so 160

scene_loop:

	;======================================
	; BANK0

	sta	E7_SET_256_BANK0					; 4
	jsr	line1+2		; skip 4 cycles
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1

	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2

	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3

	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4

	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5

	;======================================
	; BANK1

	sta	E7_SET_256_BANK1					; 4

	jsr	line1+2		; skip 4 cycles
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1

	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2

	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3

	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4

	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5

	;======================================
	; BANK2

	sta	E7_SET_256_BANK2					; 4

	jsr	line1+2		; skip 4 cycles
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1

	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2

	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3

	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4

	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5

	;======================================
	; BANK3

	sta	E7_SET_256_BANK3					; 4

	jsr	line1+2		; skip 4 cycles
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1
	jsr	line1

	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2
	jsr	line2

	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3
	jsr	line3

	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4
	jsr	line4

	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5
	jsr	line5


	lda	#0
	sta	COLUPF
	sta	WSYNC

	ldx	#13
	jsr	repeat_wsync


	lda	#0
	ldx	#4
	ldy	#12
	jsr	put_pixel

	sta	WSYNC



	;==========================
	; overscan for 30 scanlines
	;==========================

	ldx	#29
	jsr	common_overscan

	;========================
	;
	;========================
	;

	sta	WSYNC

	lda	FRAMEL
	cmp	#PLASMA_TIME_L
	bne	not_done_scene
	lda	FRAMEH
	cmp	#PLASMA_TIME_H
	beq	done_scene

not_done_scene:
	jmp	start_scene						; 3
; 18

done_scene:
; 16



	rts


.align $100
draw_routine1:
.incbin "draw_routine.bin"



next_effect_l:
	.byte   $00,$00
next_effect_h:
	.byte   $01,$ff



	;========================================
	; put_pixel
	;========================================
	; 10x20 -- x=xpos, y=pos, a=color
	;	uses OUTL
put_pixel:
	; bank=ypos/5

	sta	PIXEL_COLOR						; 3
	stx	PIXEL_XPOS						; 3
;	sty	PIXEL_YPOS						; 3

	; set bank

	ldx	bank_lookup,Y						; 4
	sta	E7_SET_256_BANK0,X					; 5

	lda	#$18
	sta	OUTH

	lda	y_lookup,Y
	sta	OUTL

	lda	PIXEL_XPOS
	asl
	asl
	tay

	lda	PIXEL_COLOR
	sta	(OUTL),Y

	rts

bank_lookup:
	.byte 0,0,0,0,0
	.byte 1,1,1,1,1
	.byte 2,2,2,2,2
	.byte 3,3,3,3,3

y_lookup:
	.byte (0*50)+9,(0*50)+9,(0*50)+9,(0*50)+9,(0*50)+9
	.byte (1*50)+9,(1*50)+9,(1*50)+9,(1*50)+9,(1*50)+9
	.byte (2*50)+9,(2*50)+9,(2*50)+9,(2*50)+9,(2*50)+9
	.byte (3*50)+9,(3*50)+9,(3*50)+9,(3*50)+9,(3*50)+9

