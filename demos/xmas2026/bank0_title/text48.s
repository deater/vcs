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

	lda	FONT_COLOR	; bright white				; 3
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

	jmp	alignit
.align $100
alignit:
	sta	WSYNC

	;==========================
	; now scanline 3+(0..41)
	;==========================

title_spriteloop:
; 0
	lda	vmw_prod0,X		; load sprite0 data		; 4+
	sta	GRP0			; 0->[GRP0] [GRP1 (?)]->GRP1	; 3
; 7
	lda	vmw_prod1,X		; load sprite1 data		; 4+
	sta	GRP1			; 1->[GRP1], [GRP0 (0)]-->GRP0	; 3
; 14
	lda	vmw_prod2,X		; load sprite2 data		; 4+
	sta	GRP0			; 2->[GRP0], [GRP1 (1)]-->GRP1	; 3
; 21

	lda	vmw_prod5,X		; sprite5			; 4+
	sta	TEMP1			; save for later		; 3
; 28
	lda	vmw_prod4,X		; sprite4			; 4+
	tay				; save in Y			; 2
; 34
	lda	vmw_prod3,X		; sprite3			; 4+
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

	nop
	nop
	lda	$80
	lda	$80

;	lda	credits_colors,X	; 4
;	sta	COLUP0			; 3
;	sta	COLUP1			; 3

; 71
	cpx	#7							; 2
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

