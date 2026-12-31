; ds for Atari 2600

; For E7 bank-switched cartridge (16k ROM, 2k RAM)

; by Vince `deater` Weaver <vince@deater.net>

.include "../../vcs.inc"

.include "zp.inc"

.include "bank0_routines.inc"
.include "bank1_routines.inc"
.include "bank2_routines.inc"
.include "bank3_routines.inc"
.include "bank4_routines.inc"
.include "bank5_routines.inc"
.include "bank6_routines.inc"

	;==============================
	;==============================

ds_demo:
	sei		; disable interrupts
	cld		; clear decimal bit

restart_test:

	; init zero page and addresses to 0

	ldx	#0
	txa
clear_loop:
	dex
	txs
	pha
	bne	clear_loop

	; S=$FF, A=$00, X=$00, Y=??

	;==============================
	; init music
	;==============================

.include "bank6_music/jingle_init.s"

	;==============================
	; var init
	;==============================

	; init code sets to 0

	;==============================
	; Run Scenes
	;==============================
again:

	sta	E7_SET_BANK0
	jsr	do_checkers
	jsr	do_title

	sta	E7_SET_BANK2
	jsr	do_snowflake

;	sta	E7_SET_BANK3
;	jsr	do_knowthis

	sta	E7_SET_BANK4
	jsr	do_scene

	sta	E7_SET_BANK1
	jsr	do_cc

	sta	E7_SET_BANK5
	jsr	do_credits

	jmp	again

	;===========================
	; common routines
	;===========================

	.include "zx02_optim.s"
	.include "common_routines.s"


	;===========================
	; trampoline to music code
	;===========================
do_play_music:
	sta	PAGE_SAVE
	sta	E7_SET_BANK6
	jsr	play_music

	; restore page

	ldx	PAGE_SAVE
	sta	E7_SET_BANK0,X
	rts

;.include "bank7_to_256_copy.s"
.include "256_to_1k_copy.s"
.include "rom_to_256_copy.s"
.include "rom_to_256_copy_108.s"

.align $100
	.include "position.s"
	.include "inc_frame.s"
;	.include "random8.s"

	.include "draw_big_pixels.s"
	.include "update_colors.s"


; e7 signature for MAME */
; this is LDA $FFE5
;.byte $ad, $e5, $ff

.segment "BANKSWITCH"
	.byte $00

.segment "IRQ_VECTORS"
	.word ds_demo	; NMI
	.word ds_demo	; RESET
	.byte $E7,$00	; IRQ
