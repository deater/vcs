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
	; setup first char twist


;	lda	FRAMEL
;	lsr
;	lsr
;	clc
;	adc	TEMP

;	and	#$7


;	lda	FRAMEL
;	lsr
;	lsr

;	and	#$7
;	tay
;	lda	sine_offsets,Y
;	sta	HMP0

	sta	WSYNC
;	sta	HMOVE


	;=======================
	; scanline 37 -- config
; 0
	ldx	#0							; 2
	stx	COLUBK		; black background			; 3

	; try to do this early enough to avoid on-screen arifact
	stx	VBLANK			; turn on beam			; 3

	stx	GRP0							; 3
	stx	GRP1							; 3
	stx	CTRLPF		; unreflect playfield			; 3
	stx	REFP1		; don't reflect sprite1			; 3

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
	; draw desktop
	;=============================================


snowflake_loop:
; 0

	ldy	#0			; /12 counter
	ldx	#0			; row
	stx	TEMP
snowflake_inner:

	lda	merry_christmas,X
	sta	GRP0

	iny
	cpy	#12
	bne	no_shift

;	clc
;	lda	FRAMEL
;	lsr
;	lsr

	inc	TEMP

	lda	FRAMEL
	lsr
	lsr
	lsr
	clc
	adc	TEMP

	and	#$7
	tay
	lda	sine_offsets,Y
	sta	HMP0

	ldy	#0

	sta	WSYNC
	sta	HMOVE
	jmp	done_shift
no_shift:
	sta	WSYNC

done_shift:

	inx
	cpx	#191
	bne	snowflake_inner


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
