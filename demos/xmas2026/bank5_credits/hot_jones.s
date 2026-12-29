	;====================================================
	;====================================================
	; draw hot jones
	;====================================================
	;====================================================
	;       that's so much jones

	;	80 scalines that is, each 4 tall so 20
; 14
	ldy	#0							; 2


	stx	VDELP0		;  turn off sprite delay
	stx	VDELP1

	lda	#NUSIZ_DOUBLE_SIZE
	sta	NUSIZ0

	ldx	#3
oog:
	nop
	dex
	bne	oog

	sta	RESP0

	lda	#$20
	sta	HMP0

	lda	#NUSIZ_DOUBLE_SIZE
	sta	NUSIZ1

	lda	#$0
	sta	GRP1

	lda	#$44
	sta	COLUP1

	ldx	#0							; 2
	sta	WSYNC
; 0
	sta	HMOVE
; 3


	;=================================================
	; duplicated so room for sprinkles
	;=================================================

hot_jones_loop:

	;===========================================
	; EVEN row
	;===========================================

; 3
	lda	hj_colors,X	;					; 4
	sta	COLUPF		; set playfield color			; 3
; 10

	;=========================================
	; must write PF0 before CPU 22 [GPU 68]
	lda	#0		; always 0				; 2
	sta	PF0				;			; 3
; 15

	;=========================================
	; must write PF1 before CPU 28 [GPU 84]

	sta	PF1							; 3
; 18

	;=========================================
	; must write PF2 before CPU 38 [GPU 116]
	lda	hj_playfield2_left,X		;			4+
	sta	PF2				;			3
; 25


	;=============================================================
	; must write PF0 after 28 but before CPU 49 [GPU 148]
	lda	hj_playfield0_right,X		;			4+
	sta	PF0				;			3

; 32

	;=============================================================
	; must write PF1 after 38 but before CPU 54 [GPU 164]

	lda	hj_playfield1_right,X		;			4+
	sta	PF1				;			3

; 39


	;=========================================================
	; must write PF2 CPU after 49 but before 65 [GPU 196]

	iny					; also timing		; 2
	tya								; 2
	lsr								; 2
	lsr								; 2
	tax								; 2
; 49

	lda	#0				;			2
	sta	PF2				;			3
; 54

	lda	hj_overlay_colors,X				; 4
	sta	COLUP0						; 3
; 61
	lda	hj_overlay_sprite,X				; 4
	sta	GRP0						; 3
; 68

	lda	sprinkles,Y					; 4

; 72

no_sprinks:


; 73
	sta	WSYNC						; 3




	;==================================================

; 0
	sta	GRP1						; 3
;	lda	$80		; nop3

	;===========================================
	; ODD row
	;===========================================

; 3
	lda	hj_colors,X	;					; 4
	sta	COLUPF		; set playfield color			; 3
; 10

	;=========================================
	; must write PF0 before CPU 22 [GPU 68]
	lda	#0		; always 0				; 2
	sta	PF0				;			; 3
; 15

	;=========================================
	; must write PF1 before CPU 28 [GPU 84]

	sta	PF1							; 3
; 18

	;=========================================
	; must write PF2 before CPU 38 [GPU 116]
	lda	hj_playfield2_left,X		;			4+
	sta	PF2				;			3
; 25


	;=============================================================
	; must write PF0 after 28 but before CPU 49 [GPU 148]
	lda	hj_playfield0_right,X		;			4+
	sta	PF0				;			3

; 32

	;=============================================================
	; must write PF1 after 38 but before CPU 54 [GPU 164]

	lda	hj_playfield1_right,X		;			4+
	sta	PF1				;			3

; 39


	;=========================================================
	; must write PF2 CPU after 49 but before 65 [GPU 196]

	iny					; also timing		; 2
	tya								; 2
	lsr								; 2
	lsr								; 2
	tax								; 2
; 49

	lda	#0				;			2
	sta	PF2				;			3
; 54

	lda	hj_overlay_colors,X				; 4
	sta	COLUP0						; 3
; 61
	lda	hj_overlay_sprite,X				; 4
	sta	GRP0						; 3
; 68



; 71 at most

	cpy	#80						; 2

	sta	WSYNC						; 3

	bne	hot_jones_loop					;  2/3


done_hot_jones_loop:

; 75



