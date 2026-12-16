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

	lda	#4
	ldx	#0
	jsr	set_pos_x

	sta	WSYNC
	sta	HMOVE


	;===================
	; now scanline 32
	;===================
	; change effect
; 0


	sta	WSYNC



	;=======================
	; scanline 37 -- config
; 0
	ldx	#0							; 2
	lda	#$A8
	sta	COLUBK							; 3

	; try to do this early enough to avoid on-screen arifact
	stx	VBLANK			; turn on beam			; 3

	stx	GRP0							; 3
	stx	GRP1							; 3
	stx	CTRLPF		; unreflect playfield			; 3
	stx	REFP1		; don't reflect sprite1			; 3

	; turn off sprite delay
	stx	VDELP0							; 3
	stx	VDELP1							; 3

	lda	#NUSIZ_QUAD_SIZE					; 2
	sta	NUSIZ0							; 3

	jmp	oof2
.align $100

oof2:



	sta	WSYNC



	;=============================================
	;=============================================
	; draw desktop
	;=============================================


snowflake_loop:
; 0

	ldx	#192
	jsr	repeat_wsync


done_loop:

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




