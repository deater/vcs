	; copy colors from 256 bank X
	; to the fixed location in bank7 10x20

	; this is fixed 10x10 colors

	; always assume return to BANK0

	;===============================
	; update_colors
	;===============================
	; 256B bank in X

	; 25+10*(19+10-1+(25*10))
	; 25+10*(28+250)
	; 25+10*278
	; 25+2780 = 2805/76= 37 scanlines?

update_colors:
;  6
	sta     E7_SET_BANK7_RAM	; switch to 1k bank7		; 3

	sta	E7_SET_256_BANK0,X	; switch to proper 256 bank	; 5
; 14
	; setup output
	; bank=ypos/5

	sta	PIXEL_COLOR						; 3
	stx	PIXEL_XPOS						; 3
; 20
	ldx	#0							; 2
	stx	TEMPROW							; 3
; 25
uc_outer_loop:

	ldy	TEMPROW							; 3

	lda	y_lookup_h,Y						; 4
	sta	OUTH							; 3

	lda	y_lookup_l,Y						; 4
	sta	OUTL							; 3

	ldy	#0							; 2
; 19

uc_inner_loop:
	lda	E7_256B_READ_ADDR,X					; 4
	sta	(OUTL),Y						; 6
	inx								; 2
	iny			; 4 apart				; 2
	iny								; 2
	iny								; 2
	iny								; 2
	cpy	#40							; 2
	bne	uc_inner_loop						; 2/3
; 25
	inc	TEMPROW							; 5

	cpx	#100							; 2
	bne	uc_outer_loop						; 2/3

; 51
	sta     E7_SET_BANK0		; return to bank0		; 3
	rts
; 57


BANK_SKIP = 3	; was 2
KERNEL_SIZE = 51
Y_OFFSET = 10
ROW_OFFSET = 2

y_lookup_l:
	.byte (0*KERNEL_SIZE)+Y_OFFSET,(1*KERNEL_SIZE)+Y_OFFSET
	.byte (2*KERNEL_SIZE)+Y_OFFSET,(3*KERNEL_SIZE)+Y_OFFSET
	.byte (4*KERNEL_SIZE)+Y_OFFSET

	.byte (0*KERNEL_SIZE)+Y_OFFSET,(1*KERNEL_SIZE)+Y_OFFSET
	.byte (2*KERNEL_SIZE)+Y_OFFSET,(3*KERNEL_SIZE)+Y_OFFSET
	.byte (4*KERNEL_SIZE)+Y_OFFSET

y_lookup_h:
	.byte $F0,$F0,$F0,$F0,$F0
	.byte $F1,$F1,$F1,$F1,$F1
