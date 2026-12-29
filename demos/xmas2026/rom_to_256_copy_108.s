	;================================
	; copy to 256, 108 bytes version
	;================================
	; src is in INL,INH
	; X is which 256 page

	; 7-1+6+ 108*17 = 1848/76= ~24
	;	plus overhead really 25

rom_to_256_copy_108:
	sta	E7_SET_256_BANK0,X					; 5
	ldy	#0							; 2
copy_256_108_loop:
	lda	(INL),Y							; 5
	sta	$1800,Y							; 5
	iny								; 2
	cpy	#108							; 2
	bne	copy_256_108_loop					; 2/3

	sta	WSYNC

	rts
