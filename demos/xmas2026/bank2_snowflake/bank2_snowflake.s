; desktop screen

.include "../../../vcs.inc"

; zero page addresses

.include "../zp.inc"

.include "../common_routines.inc"
.include "../timing.inc"

	;=======================
        ; desktop
        ;=======================
do_snowflake:

;.include "frame1_init.s"

;.include "frame2_init.s"

;.include "frame3_init.s"

start_desktop:

	;=================
	; start VBLANK
	;=================
	; this code takes 4 scanlines, it does a WSYNC soon after
	;       to ensure 3 scanlines total
	; this means it's really stealing one of the previous frame's lines

	jsr	common_vblank

; 9

	;=============================
	;=============================
	;=============================
	; 37 lines of vertical blank
	;=============================
	;=============================
	;=============================


	;=============================
	; scanlines 0..19 (unused)
	;=============================

        ldx     #19
	jsr	repeat_wsync
; 8


	;================================
	; play music -- scanlines 20..30
	;================================
	; takes 11 lines, doesn't WSYNC

	lda	#2		; our bank
	jsr	do_play_music
	sta	WSYNC

	;====================
	; now in scanline 31
	;====================

	jsr	inc_frame

        sta     WSYNC


	;=======================
	; scanline 33/34/35/36

	lda	FRAMEL
	lsr
	lsr
	lsr
	and	#$7
	tay
	lda	start_value,Y

;	lda	#32		; xposition 4?
	ldx	#0		; sprite0
	jsr	set_pos_x

	sta	WSYNC
	sta	HMOVE


	;===================
	; now scanline 32
	;===================
	;
; 0
	; setup playfield colors

	lda	#$0e
	sta	COLUPF

	sta	WSYNC


	;=======================
	; scanline 37 -- config
; 0
	ldx	#0							; 2
	stx	COLUBK		; black background			; 3

	; try to do this early enough to avoid on-screen arifact
	stx	VBLANK			; turn on beam			; 3

	stx	GRP0							; 3
	stx	GRP1							; 3
	stx	REFP1		; don't reflect sprite1			; 3

	lda	#CTRLPF_REF						; 2
	sta	CTRLPF		; reflect playfield			; 3


	; turn off sprite delay
	stx	VDELP0							; 3
	stx	VDELP1							; 3

	lda	#NUSIZ_ONE_COPY						; 2
	sta	NUSIZ0							; 3

	lda	#68		; red
	sta	COLUP0		; sprite0 color

	lda	#$ff
	sta	GRP0

	sta	WSYNC



	;=============================================
	;=============================================
	; draw snowflake
	;=============================================
	;=============================================


draw_snowflake:

; 0

	ldy	#0			; /12 counter			; 2
	ldx	#0			; row				; 2
	stx	TEMP			; saved row			; 3
	lda	$80			; nop3

	;=======================================
	; snowflake loop

snowflake_inner:

; 10
	lda	merry_christmas,X	; load xmas string data		; 4
	sta	GRP0			; store out to sprite		; 3
; 17

	iny				; see if need to sine		; 2
	cpy	#12			; only do it every 12 rows	; 2
	bne	no_shift						; 2/3
; 23

	;===========================
	; shift sine

	inc	TEMP			; ?				; 5

; 28
	lda	FRAMEL			; adjust based on FRAME		; 3
	lsr								; 2
	lsr								; 2
	lsr								; 2
	clc								; 2
	adc	TEMP							; 3
; 31
	and	#$7							; 2
	tay								; 2
; 46
	lda	sine_offsets,Y						; 4
; 50
	ldy	#0							; 2
; 52
	jmp	done_shift

	;======================================
	; no shift
no_shift:
; 24
	tya
	pha

	txa
	lsr
	lsr
	tay

	lda	#0
;	lda	snowflake_playfield0_left,Y
	sta	PF0
	lda	snowflake_playfield1_left,Y
	sta	PF1
	lda	snowflake_playfield2_left,Y
	sta	PF2

	pla
	tay

	lda	#0			; don't	shift			; 2

done_shift:
; 26/55
	sta	HMP0							; 3
; 29/58
	sta	WSYNC
	sta	HMOVE							; 3

	inx								; 2
	cpx	#191							; 2
	bne	snowflake_inner						; 3/2


done_loop:

	sta	WSYNC

; 75

	;==========================
	; overscan for 30 scanlines
	;==========================

	ldx	#29
	jsr	common_overscan

	lda	FRAMEL
	cmp	#DESKTOP_TIME_L
	bne	not_done_desktop
	lda	FRAMEH
	cmp	#DESKTOP_TIME_H
	beq	done_desktop

not_done_desktop:
        jmp     start_desktop						; 3



done_desktop:

	rts


merry_christmas:
	.include "alphabet/m.inc"
	.include "alphabet/e.inc"
	.include "alphabet/r.inc"
	.include "alphabet/r.inc"
	.include "alphabet/y.inc"
	.include "alphabet/space.inc"
	.include "alphabet/c.inc"
	.include "alphabet/h.inc"
	.include "alphabet/r.inc"
	.include "alphabet/i.inc"
	.include "alphabet/s.inc"
	.include "alphabet/t.inc"
	.include "alphabet/m.inc"
	.include "alphabet/a.inc"
	.include "alphabet/s.inc"
	.include "alphabet/space.inc"

sine_offsets:

;	.byte $30,$30,$30,$00,$D0,$D0,$D0,$00
;	.byte $00,$30,$30,$30,$00,$D0,$D0,$D0
;	.byte $D0,$00,$30,$30,$30,$00,$D0,$D0
;	.byte $D0,$D0,$00,$30,$30,$30,$00,$D0
;	.byte $D0,$D0,$D0,$00,$30,$30,$30,$00
;	.byte $00,$D0,$D0,$D0,$00,$30,$30,$30
;	.byte $30,$00,$D0,$D0,$D0,$00,$30,$30
	.byte $30,$30,$00,$D0,$D0,$D0,$00,$30

START=32

start_value:
	.byte START+3,START+6,START+9,START+9,START+6,START+3,START,START
.if 0

	.byte 38,41,41,38,35,32,32,35
	.byte 41,41,38,35,32,32,35,38
	.byte 41,38,35,32,32,35,38,41
	.byte 38,35,32,32,35,38,41,41
	.byte 35,32,32,35,38,41,41,38
	.byte 32,32,35,38,41,41,38,35
	.byte 32,35,38,41,41,38,35,32

	.byte +3 +3
	.byte +3 -
	.byte +0
	.byte -3
	.byte -3
	.byte -3
	.byte +0
	.byte +3

.endif

.include "snowflake_pf.inc"
