; VMW LOGO

.include "../../../vcs.inc"

; zero page addresses

.include "../zp.inc"

.include "../common_routines.inc"
.include "../timing.inc"


	;=======================
        ; vmw_logo
        ;=======================
do_title:

.include "frame1_init.s"

.include "frame2_init.s"

	;==========================
	; title screen
	;==========================
	; ideally VBLANK=2 (beam off)
	; takes 4 scanlines total

start_title:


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

        ldx     #32
	jsr	repeat_wsync

	;================================
	; play music -- scanlines 22..32
	;================================
	; takes 11 lines?

;	lda	#0		; our bank
;	jsr	do_hplay_music

	nop	; preserve alignment
	nop
	nop
	nop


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

	sta	WSYNC


	;====================
	; now in scanline 35
	;====================
	; set up snow

	lda	#$0E
	sta	COLUP0
	sta	COLUP1

	lda	#$0
	sta	GRP0
	sta	GRP1

	lda	#NUSIZ_TWO_COPIES_WIDE
	sta	NUSIZ0
	sta	NUSIZ1

	sta	RESP0

	ldx	#1
sp2_loop:
	dex
	bne	sp2_loop
	sta	RESP1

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

	ldy	#0				; snow offset

	sta	WSYNC

	; 20 blocks tall, each 8 lines so 160


	;==========================================
	; call into code to draw the 10x10 graphics
	; this lives in BANK7 1k RAM so have to trampoline
	; through main bank

	jsr	draw_big_pixels

	;====================================================


	lda	#0
	sta	COLUPF
	sta	WSYNC

	;=====================================================

.include "text48.s"

	;=====================================================


	ldx	#44
	jsr	repeat_wsync

	sta	WSYNC

	;=====================================================
	; update fade

	lda	FRAMEL
	and	#$3
	bne	skip_fade

	inc	FADE_PROGRESS

skip_fade:

	lda	FADE_PROGRESS
	and	#$3f

	tax

	lda	font_color,X
	sta	FONT_COLOR

	lda	fade_table,X
	tax

	jsr	update_colors ; 35 scanlines?

	sta	WSYNC


	;==========================
	; overscan for 30 scanlines
	;==========================

	ldx	#28
	jsr	common_overscan



	;========================
	;
	;========================
	;

	sta	WSYNC

	lda	FADE_PROGRESS
	cmp	#64
	beq	done_title

	lda	FRAMEL
	cmp	#TITLE_TIME_L
	bne	not_done_title
	lda	FRAMEH
	cmp	#TITLE_TIME_H
	beq	done_title

not_done_title:
	jmp	start_title						; 3
; 18

done_title:
; 16



	rts


.align $100
draw_routine1:
.incbin "draw_routine.bin"

.include "checkers.s"

;.align $100
.include "vmw_prod.inc"

; colors for the logo fade
; 0 = all black
; 3 = full brightness

.include  "vmw_logo_colors0.inc"
.include  "vmw_logo_colors1.inc"
.include  "vmw_logo_colors2.inc"
.include  "vmw_logo_colors3.inc"


fade_table:
	.byte 0,0,1,1,2,2,3,3
	.byte 3,3,3,3,3,3,3,3
	.byte 3,3,3,3,3,3,3,3

	.byte 3,3,3,3,3,3,3,3
	.byte 3,3,3,3,3,3,3,3
	.byte 3,3,3,3,3,3,3,3
	.byte 3,3,3,3,3,3

	.byte 3,3,2,2,1,1,0,0
	.byte 0,0

font_color:
	.byte 0,0,$02,$02,$08,$08,$0E,$0E
	.byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
	.byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E

	.byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
	.byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
	.byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
	.byte $0E,$0E,$0E,$0E,$0E,$0E

	.byte $0E,$0E,$08,$08,$02,$02,0,0
	.byte 0,0
