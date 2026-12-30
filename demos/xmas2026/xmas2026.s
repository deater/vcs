; ds for Atari 2600

; this creates the final ROM image after segments were
;	created separtely

; For E7 bank-switched cartridge (16k ROM, 2k RAM)

;	1FE0 - 1FE6 activates that bank of ROM into $1000-$17FF
;	1FE7 activates 1k of RAM instead (1000-13FF is write, 1400-17ff read)
;	1FE8 - 1FEB activates which of 4 256B RAM banks show up at $1800/$1900
;	1A00 - 1FDF ROM always visible

; by Vince `deater` Weaver <vince@deater.net>


.incbin	"bank0_title/bank0_title.bin"		; 2k
.incbin	"bank1_cc/bank1_cc.bin"			; 2k
.incbin	"bank2_snowflake/bank2_snowflake.bin"	; 2k
;.incbin	"bank3_knowthis/bank3_knowthis.bin"	; 2k
.incbin	"rom_bank3.bin"				; 2k
.incbin	"bank4_scene/bank4_scene.bin"		; 2k
.incbin	"bank5_credits/bank5_credits.bin"	; 2k
.incbin	"bank6_music/bank6_music.bin"		; 2k
.incbin	"zero_512.bin"				; 512 bytes
.incbin	"main.bin"				; 1.5k
