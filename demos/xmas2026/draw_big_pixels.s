; hard coded to run from bank0

line1 = E7_1K_READ_ADDR
line2 = E7_1K_READ_ADDR+$33
line3 = E7_1K_READ_ADDR+$66
line4 = E7_1K_READ_ADDR+$99
line5 = E7_1K_READ_ADDR+$CC

line6 =  E7_1K_READ_ADDR+$100
line7 =  E7_1K_READ_ADDR+$133
line8 =  E7_1K_READ_ADDR+$166
line9 =  E7_1K_READ_ADDR+$199
line10 = E7_1K_READ_ADDR+$1CC

draw_big_pixels:

	sta     E7_SET_BANK7_RAM

	sta	WSYNC

	; 10 blocks tall, each 8 lines so 80

	;======================================

	jsr	line1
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

	jsr	line6
	jsr	line6
	jsr	line6
	jsr	line6
	jsr	line6
	jsr	line6
	jsr	line6
	jsr	line6

	jsr	line7
	jsr	line7
	jsr	line7
	jsr	line7
	jsr	line7
	jsr	line7
	jsr	line7
	jsr	line7

	jsr	line8
	jsr	line8
	jsr	line8
	jsr	line8
	jsr	line8
	jsr	line8
	jsr	line8
	jsr	line8

	jsr	line9
	jsr	line9
	jsr	line9
	jsr	line9
	jsr	line9
	jsr	line9
	jsr	line9
	jsr	line9

	jsr	line10
	jsr	line10
	jsr	line10
	jsr	line10
	jsr	line10
	jsr	line10
	jsr	line10
	jsr	line10

	sta     E7_SET_BANK0

	rts
