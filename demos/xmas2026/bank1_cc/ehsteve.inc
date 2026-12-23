.align $100
; Using background color $00
es_top_colors:
	.byte $0E,$0E,$0E,$5E,$5E,$5E,$5E,$5E	; 0
	.byte $5E,$5E,$5E,$5E,$0E,$5E,$1E,$5E	; 1
	.byte $5E,$5E,$5C,$5C,$5A,$5A,$5A,$5A	; 2
es_bottom_colors:
	.byte $AC,$AC,$AC,$AC,$AC,$AC,$AC,$AC	; 3
	.byte $AE,$AE,$AE,$AE,$AE,$AE,$AE,$AE	; 4
	.byte $AE,$AE,$AE,$AE,$AE,$AE,$AE,$AE	; 5


es_top_playfield0_left:
	.byte $00,$20,$00,$00,$00,$00,$00,$40	; 0
	.byte $40,$50,$50,$50,$50,$50,$50,$50	; 1
	.byte $50,$70,$70,$70,$F0,$F0,$F0,$F0	; 2
es_bottom_playfield0_left:
	.byte $80,$00,$F0,$00,$C0,$70,$00,$00	; 3
	.byte $F0,$70,$10,$00,$F0,$F0,$F0,$70	; 4
	.byte $00,$C0,$E0,$F0,$F0,$F0,$00,$00	; 5


es_top_playfield1_left:
	.byte $80,$00,$02,$00,$00,$00,$00,$90	; 0
	.byte $92,$92,$B2,$B2,$FA,$FA,$FA,$FB	; 1
	.byte $FB,$FB,$FB,$FB,$FF,$FF,$FF,$FF	; 2
es_bottom_playfield1_left:
	.byte $C3,$3C,$C1,$3E,$F1,$0E,$3C,$78	; 3
	.byte $87,$0F,$1E,$3E,$C1,$83,$07,$07	; 4
	.byte $0F,$F0,$E0,$E0,$C1,$C1,$3E,$7C	; 5

es_top_playfield2_left:
	.byte $00,$04,$20,$01,$01,$01,$01,$11	; 0
	.byte $11,$55,$55,$57,$57,$57,$57,$DF	; 1
	.byte $DF,$DF,$FF,$FF,$FF,$FF,$FF,$FF	; 2
es_bottom_playfield2_left:
	.byte $AC,$52,$59,$A6,$B3,$4C,$6E,$67   ; 3
	.byte $98,$98,$8C,$8C,$73,$31,$31,$39   ; 4
	.byte $38,$C7,$C7,$C7,$C3,$C3,$3C,$3C   ; 5

