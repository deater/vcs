.align $100
; Using background color $00
hj_colors:
	.byte             $C6,$C2,$0E,$C6,$CC	; 3
	.byte $CC,$CC,$CC,$CC,$CC,$CC,$CC,$CC	; 4
	.byte $CC,$CC,$CC,$CC,$CC,$CC,$CC,$00	; 5

hj_playfield2_left:
	.byte             $F0,$F8,$F0,$F8,$F8	; 3
	.byte $F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8	; 4
	.byte $F8,$F8,$F8,$F8,$F8,$F8,$F0,$00	; 5

hj_playfield0_right:
	.byte             $30,$30,$30,$70,$F0	; 3
	.byte $F0,$70,$70,$70,$70,$70,$70,$F0	; 4
	.byte $F0,$F0,$70,$70,$70,$70,$30,$00	; 5

hj_playfield1_right:
	.byte             $00,$00,$00,$00,$80	; 3
	.byte $80,$80,$80,$80,$80,$80,$80,$80	; 4
	.byte $80,$00,$00,$00,$00,$00,$00,$00	; 5
