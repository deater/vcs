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

	lda	#32		; xposition 4?
	ldx	#0		; sprite0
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

	lda	#64		; red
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

	ldx	#191
	ldy	#0
snowflake_inner:

	lda	m_data,Y
	sta	GRP0

	iny
	cpy	#12
	bne	oof
	ldy	#0
oof:

	sta	WSYNC

	dex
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

string_data: ;M E R R Y   C H R I S T M A S
	.byte 0

m_data:
	.byte $C3			; **    **
	.byte $E7			; ***  ***
	.byte $FF			; ********
	.byte $DB			; ** ** **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $00
	.byte $00

e_data:
	.byte $FF			; ********
	.byte $FF			; ********
	.byte $C0			; **
	.byte $C0			; **
	.byte $FE			; *******
	.byte $FE			; *******
	.byte $C0			; **
	.byte $C0			; **
	.byte $FF			; ********
	.byte $FF			; ********
	.byte $00
	.byte $00

r_data:
	.byte $FE			; *******
	.byte $FF			; ********
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $FE			; *******
	.byte $FE			; *******
	.byte $D8			; ** **
	.byte $CC			; **  **
	.byte $C6			; **   **
	.byte $C3			; **    **
	.byte $00
	.byte $00

y_data:
	.byte $C3			; **    **
	.byte $CE			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $FF			; ********
	.byte $7F			;  *******
	.byte $03			;       **
	.byte $C3			; **    **
	.byte $FF			; ********
	.byte $7E			;  ******
	.byte $00
	.byte $00

space_data:
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00
	.byte 00

c_data:
	.byte $7F			;  *******
	.byte $FF			; ********
	.byte $C0			; **
	.byte $C0			; **
	.byte $C0			; **
	.byte $C0			; **
	.byte $C0			; **
	.byte $C0			; **
	.byte $FF			; ********
	.byte $7F			;  *******
	.byte $00
	.byte $00

h_data:
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $FF			; ********
	.byte $FF			; ********
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $00
	.byte $00

i_data:
	.byte $FF			; ********
	.byte $FF			; ********
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $FF			; ********
	.byte $FF			; ********
	.byte $00
	.byte $00

s_data:
	.byte $7F			;  *******
	.byte $FF			; ********
	.byte $C0			; **
	.byte $C0			; **
	.byte $7C			;  *****
	.byte $3E			;   *****
	.byte $03			;       **
	.byte $03			;       **
	.byte $FF			; ********
	.byte $FE			; *******
	.byte $00
	.byte $00

t_data:
	.byte $FF			; ********
	.byte $FF			; ********
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $18			;    **
	.byte $00
	.byte $00

a_data:
	.byte $18			;    **
	.byte $3C			;   ****
	.byte $66			;  **  **
	.byte $C3			; **    **
	.byte $FF			; ********
	.byte $FF			; ********
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $C3			; **    **
	.byte $00
	.byte $00
