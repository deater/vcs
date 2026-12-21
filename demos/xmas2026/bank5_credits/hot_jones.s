	;====================================================
	;====================================================
	; draw hot jones
	;====================================================
	;====================================================
	;       that's so much jones
	;	80 scalines that is, each 4 tall so 20
; 14
	ldy	#0							; 2
	ldx	#0							; 2

	stx	VDELP0		;  turn off sprite delay
	stx	VDELP1


	sta	WSYNC
; 0
	lda	$80		; nop3					; 3

	;=================================================

hot_jones_loop:
; 3
	lda	hj_colors,X	;					; 4
	sta	COLUPF		; set playfield color			; 3
; 10
	lda	#0		; always 0				; 2
	sta	PF0				;			; 3
; 15
	; must write by CPU 22 [GPU 68]
	sta	PF1							; 3
	nop								; 2
; 20
;	nop								; 2
;	nop								; 2
	; must write by CPU 28 [GPU 84]
; 24
	lda	hj_playfield2_left,X		;			4+
	sta	PF2				;			3
	; must write by CPU 38 [GPU 116]
; 31
;	nop					;			2
	lda	hj_playfield0_right,X		;			4+
	sta	PF0				;			3
	; must write by CPU 49 [GPU 148]
; 40
	lda	hj_playfield1_right,X		;			4+
	sta	PF1				;			3
	; must write by CPU 54 [GPU 164]
; 47
	lda	#0				;			2
;	nop					;			2
	sta	PF2				;			3
	; must write by CPU 65 [GPU 196]
; 54
	iny								; 2
	tya								; 2
	lsr								; 2
	lsr								; 2
	tax								; 2

; 64
	lda	hj_overlay_colors,X				; 4
	sta	COLUP0						; 3
; 71
	lda	hj_overlay_sprite,X				; 4
	sta	GRP0						; 3
; 78



; 71 at most

	cpy	#80						; 2

	sta	WSYNC						; 3

	bne	hot_jones_loop					;  2/3


done_hot_jones_loop:

; 75
