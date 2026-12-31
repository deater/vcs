; zero page addresses

DONE_TITLE	= $80

FIRST_TIME	= $85
FRAMEL		= $86
FRAMEH		= $87
POS_TEMP	= $88	; position
PAGE_SAVE	= $89	; music
SPRITE_OFFSET	= $8A	; desktop
SPRITE_LENGTH	= $8B	; desktop
INL		= $8C
INH		= $8D
OUTL		= $8E
OUTH		= $8F

ZX02_PAGE_SAVE	= $90
XX		= $91
YY		= $92
EXTRACOL	= $93
TEMP		= $97
TEMPROW		= $98
PIXEL_XPOS	= $99
PIXEL_COLOR	= $9A
SCENE_X		= $9B
SCENE_Y		= $9C
SCENE_OFFSET	= $9D
SNOW_TEMP	= $9E	; snowflake
FADE_PROGRESS	= $9E	; title
SNOW_TEMP2	= $9F	; snowflake
FONT_COLOR	= $9F	; title

;BANK_1K_DATA_0	= $98
;BANK_1K_DATA_1	= $99
;BANK_1K_DATA_2	= $9A
;BANK_1K_DATA_3	= $9B
;BANK_1K_DATA_4	= $9C
;BANK_1K_DATA_5	= $9D
;BANK_1K_DATA_6	= $9E
TEMPY		= $9F

SPRITE0_YADD            = $A0
SPRITE0_X               = $A1
SPRITE0_Y               = $A2
SPRITE0_XADD            = $A3
SPRITE1_X               = $A4
SPRITE1_Y               = $A5
SPRITE_HEIGHT		= $A6
SPRITE1_XADD            = $A7
EFFECTL			= $A8
EFFECTH			= $A9
WHICH_EFFECT		= $AA
BOUNCE_SPRITE0_HIGH	= $AB
BOUNCE_SPRITE1_HIGH	= $AC
rand_a			= $AD
rand_b			= $AE
rand_c			= $AF


FONTL			= $B0	; credits
FONTH			= $B1	; credits
FONT2L			= $B2	; credits
FONT2H			= $B3	; credits
TEMP1			= $B4
IS_DRUM			= $B5	; credits
TEMP2			= $B6	; credits
CURRENT_FADE		= $B7	; title

ZIGZAG0			= $B8
ZIGZAG1			= $B9
ZIGZAG2			= $BA
ZIGZAG3			= $BB
ZIGZAG4			= $BC
ZIGZAG5			= $BD
ZIGZAG6			= $BE
ZIGZAG7			= $BF


; for the zx02 decompression

offset		=	$D0
offset_h	=	$D1
ZX0_src		=	$D2
ZX0_src_h	=	$D3
ZX0_dst		=	$D4
ZX0_dst_h	=	$D5
bitr		=	$D6
pntr		=	$D7
pntr_h		=	$D8
READ_WRITE_OFFSET=	$D9
LOCATION_LOAD_DELAY=	$DA


; tt music player
tt_timer                = $E0    ; current music timer value
tt_cur_pat_index_c0     = $E1    ; current pattern index into tt_SequenceTable
tt_cur_pat_index_c1     = $E2
tt_cur_note_index_c0    = $E3    ; note index into current pattern
tt_cur_note_index_c1    = $E4
tt_envelope_index_c0    = $E5   ; index into ADSR envelope
tt_envelope_index_c1    = $E6
tt_cur_ins_c0           = $E7   ; current instrument
tt_cur_ins_c1           = $E8
tt_ptr                  = $E9   ; temporary
tt_ptr2                 = $EA
player_time_max         = $EB

; Reserve $F0+ for the stack?

