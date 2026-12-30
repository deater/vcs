
; comes in 6 cycles in
; 6
	; was 2 bytes for 4 cycles
	;	now 4 bytes for 4 cycles

	ldy	#$00	; 2						; 2
	lda	#$00	; 2						; 2
; 10									;===4
	; skip 4 cycles entry point
;line_skip:

	; was 6 bytes for 9 cycles

	sta	GRP0	; 3						; 2
	sty	GRP1	; 3						; 2
; 16									;====8

	; want to wait until 22.66 cpu clocks?
						; cpu pixel pf		size
	lda	#$0e				; 2			; 2
	sta	COLUPF				; 3	15  3.75	; 2
; 21									; = 12
	lda	#$1e				; 2			; 2
	sta	COLUPF				; 3	30  7.5		; 2
; 26									; = 16
	lda	#$2e				; 2			; 2
	sta	COLUPF				; 3	45  		; 2
; 31									; = 20
	lda	#$3e				; 2			; 2
	sta	COLUPF				; 3	60		; 2
; 36									; = 24
	lda	#$4e				; 2			; 2
	sta	COLUPF				; 3	75		; 2
; 41									; = 28
	lda	#$5e				; 2			; 2
	sta	COLUPF				; 3	90		; 2
; 46									; = 32
	lda	#$6e							; 2
	sta	COLUPF							; 2
; 51									; = 36
	lda	#$7e							; 2
	sta	COLUPF							; 2
; 56									; = 40
	lda	#$8e							; 2
	sta	COLUPF							; 2
; 61									; = 44
	lda	#$9e							; 2
	sta	COLUPF							; 2
; 66									; = 48
	nop								; 1
	nop								; 1
; 70									; = 50

	rts								; = 51
; 6
