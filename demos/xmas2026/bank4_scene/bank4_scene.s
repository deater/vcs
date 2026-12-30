; winter scene

.include "../../../vcs.inc"

; zero page addresses

.include "../zp.inc"

.include "../common_routines.inc"
.include "../timing.inc"


line1 = $1900
line2 = $1900+$33
line3 = $1900+$66
line4 = $1900+$99
line5 = $1900+$CC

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

scene_loop:

	;======================================
	; BANK0

	sta	E7_SET_256_BANK0					; 4
	jsr	line1+BANK_SKIP		; skip 4 cycles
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

	jsr	line1+BANK_SKIP	; skip 4 cycles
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

	jsr	line1+BANK_SKIP	; skip 4 cycles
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

	jsr	line1+BANK_SKIP	; skip 4 cycles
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

	ldx	#11
	jsr	repeat_wsync

	sta	WSYNC

	;===============================
	; putpixel
	;===============================
; 0
	ldy	SCENE_OFFSET						; 3
	lda	scene,Y							; 4
; 7
	ldx	SCENE_X							; 3
	ldy	SCENE_Y							; 3
; 13
	jsr	put_pixel						; 57
; 70
	sta	WSYNC

	;===============================
	; move to next

; 0
	inc	SCENE_OFFSET						; 5
; 5
	ldx	SCENE_X							; 3
	inx								; 2
	stx	SCENE_X							; 3
	cpx	#10							; 2
; 15
	bne	scene_good						; 2/3
; 17
	; overflowed x
	ldx	#0							; 2
	stx	SCENE_X							; 3
; 22
	ldy	SCENE_Y							; 3
	iny								; 2
	sty	SCENE_Y							; 3
	cpy	#20							; 2
; 32
	bne	scene_good						; 2/3
; 34
	ldy	#0							; 2
	sty	SCENE_Y							; 3
	sty	SCENE_OFFSET						; 3

scene_good:
; 18 / 35 / 42
	sta	WSYNC



	;==========================
	; overscan for 30 scanlines
	;==========================

	ldx	#7
	jsr	common_overscan


	;==========================
	; handle snow
	;==========================


	; setup snow location

	lda	FRAMEL							; 3
	lsr								; 2
	lsr								; 2
	and	#$1f							; 2
	sta	SNOW_TEMP						; 3

	eor	#$10							; 2
	sta	SNOW_TEMP2						; 3


	ldx	#0							; 2
	lda	#$18							; 2
	sta	OUTH			; setup pointer			; 3

	sta	WSYNC

snow_loop:
; 5
	ldy	bank_lookup,X						; 4
	sta	E7_SET_256_BANK0,Y					; 5
; 14

	lda	row_sprite0_lookup,X					; 4
	sta	OUTL							; 3
; 21


	lda	#$00							; 2
	cpx	SNOW_TEMP						; 2
	bne	ig							; 2/3
	lda	#$FF							; 2
ig:
;	8 or 7

; 46
	ldy	#0							; 2
	sta	(OUTL),Y						; 6
; 54

	lda	#$00							; 2
	cpx	SNOW_TEMP2						; 2
	bne	ig2							; 2/3
	lda	#$FF							; 2
ig2:
; 62
	iny								; 2
	iny								; 2
	sta	(OUTL),Y						; 6
; 72
	inx								; 2
; 74
	sta	WSYNC

; 0
	cpx	#20							; 2
	bne	snow_loop						; 2/3


	sta	WSYNC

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


	;========================================
	; put_pixel
	;========================================
	; 10x20 -- x=xpos, y=pos, a=color
	;	uses OUTL
put_pixel:
	; bank=ypos/5
; 6
	sta	PIXEL_COLOR						; 3
	stx	PIXEL_XPOS						; 3
; 12
	; set bank

	ldx	bank_lookup,Y						; 4
	sta	E7_SET_256_BANK0,X					; 5
; 21
	lda	#$18							; 2
	sta	OUTH							; 3
; 26
	lda	y_lookup,Y						; 4
	sta	OUTL							; 3
; 33
	lda	PIXEL_XPOS						; 3
	asl								; 2
	asl								; 2
	tay								; 2
; 42
	lda	PIXEL_COLOR						; 3
	sta	(OUTL),Y						; 6
; 51
	rts
; 57

bank_lookup:
	.byte 0,0,0,0,0
	.byte 1,1,1,1,1
	.byte 2,2,2,2,2
	.byte 3,3,3,3,3

BANK_SKIP = 3	; was 2
KERNEL_SIZE = 51
Y_OFFSET = 10
ROW_OFFSET = 2

y_lookup:
	.byte (0*KERNEL_SIZE)+Y_OFFSET,(1*KERNEL_SIZE)+Y_OFFSET,(2*KERNEL_SIZE)+Y_OFFSET,(3*KERNEL_SIZE)+Y_OFFSET,(4*KERNEL_SIZE)+Y_OFFSET
	.byte (0*KERNEL_SIZE)+Y_OFFSET,(1*KERNEL_SIZE)+Y_OFFSET,(2*KERNEL_SIZE)+Y_OFFSET,(3*KERNEL_SIZE)+Y_OFFSET,(4*KERNEL_SIZE)+Y_OFFSET
	.byte (0*KERNEL_SIZE)+Y_OFFSET,(1*KERNEL_SIZE)+Y_OFFSET,(2*KERNEL_SIZE)+Y_OFFSET,(3*KERNEL_SIZE)+Y_OFFSET,(4*KERNEL_SIZE)+Y_OFFSET
	.byte (0*KERNEL_SIZE)+Y_OFFSET,(1*KERNEL_SIZE)+Y_OFFSET,(2*KERNEL_SIZE)+Y_OFFSET,(3*KERNEL_SIZE)+Y_OFFSET,(4*KERNEL_SIZE)+Y_OFFSET



row_sprite0_lookup:
	.byte (0*KERNEL_SIZE)+ROW_OFFSET,(1*KERNEL_SIZE)+ROW_OFFSET,(2*KERNEL_SIZE)+ROW_OFFSET,(3*KERNEL_SIZE)+ROW_OFFSET,(4*KERNEL_SIZE)+ROW_OFFSET
	.byte (0*KERNEL_SIZE)+ROW_OFFSET,(1*KERNEL_SIZE)+ROW_OFFSET,(2*KERNEL_SIZE)+ROW_OFFSET,(3*KERNEL_SIZE)+ROW_OFFSET,(4*KERNEL_SIZE)+ROW_OFFSET
	.byte (0*KERNEL_SIZE)+ROW_OFFSET,(1*KERNEL_SIZE)+ROW_OFFSET,(2*KERNEL_SIZE)+ROW_OFFSET,(3*KERNEL_SIZE)+ROW_OFFSET,(4*KERNEL_SIZE)+ROW_OFFSET
	.byte (0*KERNEL_SIZE)+ROW_OFFSET,(1*KERNEL_SIZE)+ROW_OFFSET,(2*KERNEL_SIZE)+ROW_OFFSET,(3*KERNEL_SIZE)+ROW_OFFSET,(4*KERNEL_SIZE)+ROW_OFFSET



.include  "scene.inc"

.align $100

;snow_data:
