LINKER_SCRIPT = ../../linker_script
CALC_ADDRESS = ../../utils/calc_address
ROM_TOOL = ../../utils/rom_tool

all:	xmas2026.e7

###


xmas2026.e7:	xmas2026.o
	ld65 -o xmas2026.e7 xmas2026.o -C $(LINKER_SCRIPT)/atari2600_e7.inc

xmas2026.o:	xmas2026.s main.bin \
	bank0_title/bank0_title.bin \
	rom_bank1.bin \
	rom_bank2.bin \
	rom_bank3.bin \
	rom_bank4.bin \
	rom_bank5.bin \
	bank6_music/bank6_music.bin \
	zero_512.bin
	ca65 -o xmas2026.o xmas2026.s


#####

# for the EEPROM
# minipro -y -p "AT28C64B" -w xmas2026_rom1.bin
#

roms:	xmas2026_rom1.bin xmas2026_rom2.bin

xmas2026_rom1.bin:      xmas2026.e7
	dd if=xmas2026.e7 of=xmas2026_rom1.bin bs=1k count=8 skip=8

xmas2026_rom2.bin:	xmas2026.e7
	dd if=xmas2026.e7 of=xmas2026_rom2.bin bs=1k count=8

###

submit:	xmas2026.zip

xmas2026.zip: xmas2026.e7
	mkdir -p demosplash2026_xmas2026
	cp xmas2026.e7 ./demosplash2026_xmas2026
	cp file_id.diz ./demosplash2026_xmas2026
	cp xmas2026_title.png ./demosplash2026_xmas2026
	zip -r xmas2026.zip demosplash2026_xmas2026

###

###

#rom_bank0.bin:	$(ROM_TOOL)
#	$(ROM_TOOL) 0 > rom_bank0.bin

rom_bank1.bin:	$(ROM_TOOL)
	$(ROM_TOOL) 1 > rom_bank1.bin

rom_bank2.bin:	$(ROM_TOOL)
	$(ROM_TOOL) 2 > rom_bank2.bin

rom_bank3.bin:	$(ROM_TOOL)
	$(ROM_TOOL) 3 > rom_bank3.bin

rom_bank4.bin:	$(ROM_TOOL)
	$(ROM_TOOL) 4 > rom_bank4.bin

rom_bank5.bin:	$(ROM_TOOL)
	$(ROM_TOOL) 5 > rom_bank5.bin

#rom_bank6.bin:	$(ROM_TOOL)
#	$(ROM_TOOL) 6 > rom_bank6.bin

###

bank0_title/bank0_title.bin:	
	cd bank0_title && make

###

bank1_cc/bank1_cc.bin:	
	cd bank1_cc && make

bank2_snowflake/bank2_snowflake.bin:	
	cd bank2_snowflake && make

#bank3_knowthis/bank3_knowthis.bin:	
#	cd bank3_knowthis && make

bank4_scene/bank4_scene.bin:	
	cd bank4_scene && make

bank5_credits/bank5_credits.bin:	
	cd bank5_credits && make

bank6_music/bank6_music.bin:	
	cd bank6_music && make

###

zero_512.bin:	
	$(ROM_TOOL) -s 512 -a "VMW-dSr-" > zero_512.bin

###

main.bin:	main.o
	ld65 -o main.bin main.o -C $(LINKER_SCRIPT)/atari2600_1a00_e7.inc


main.o:	main.s zp.inc update_colors.s \
	common_routines.s zx02_optim.s inc_frame.s
	echo "do_title = 0 " > bank0_routines.inc
	echo "do_checkers = 0 " >> bank0_routines.inc
	echo "do_cc = 0 " > bank1_routines.inc
	echo "do_snowflake = 0 " > bank2_routines.inc
	echo "do_knowthis = 0 " > bank3_routines.inc
	echo "do_scene = 0 " > bank4_routines.inc
	echo "do_credits = 0 " > bank5_routines.inc
	echo "play_music = 0 " > bank6_routines.inc
	ca65 -o main.o main.s -l main.lst
	$(CALC_ADDRESS) -a 0x1A00 -s common_vblank main.lst > common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s common_overscan main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s zx02_full_decomp main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s repeat_wsync main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s do_play_music main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s set_pos_x main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s inc_frame main.lst >> common_routines.inc
#	$(CALC_ADDRESS) -a 0x1A00 -s bank7_to_256_copy main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s ram_256_to_1k_copy main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s rom_to_256_copy main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s rom_to_256_copy_108 main.lst >> common_routines.inc
#	$(CALC_ADDRESS) -a 0x1A00 -s random8 main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s draw_big_pixels main.lst >> common_routines.inc
	$(CALC_ADDRESS) -a 0x1A00 -s update_colors main.lst >> common_routines.inc
	cd bank0_title && make
	$(CALC_ADDRESS) -a 0x1000 -s do_title bank0_title/bank0_title.lst > bank0_routines.inc
	$(CALC_ADDRESS) -a 0x1000 -s do_checkers bank0_title/bank0_title.lst >> bank0_routines.inc
	cd bank1_cc && make
	$(CALC_ADDRESS) -a 0x1000 -s do_cc bank1_cc/bank1_cc.lst > bank1_routines.inc
	cd bank2_snowflake && make
	$(CALC_ADDRESS) -a 0x1000 -s do_snowflake bank2_snowflake/bank2_snowflake.lst > bank2_routines.inc
#	cd bank3_knowthis && make
#	$(CALC_ADDRESS) -a 0x1000 -s do_knowthis bank3_knowthis/bank3_knowthis.lst > bank3_routines.inc
	cd bank4_scene && make
	$(CALC_ADDRESS) -a 0x1000 -s do_scene bank4_scene/bank4_scene.lst > bank4_routines.inc
	cd bank5_credits && make
	$(CALC_ADDRESS) -a 0x1000 -s do_credits bank5_credits/bank5_credits.lst > bank5_routines.inc
	cd bank6_music && make
	$(CALC_ADDRESS) -a 0x1000 -s play_music bank6_music/bank6_music.lst > bank6_routines.inc
	ca65 -o main.o main.s -l main.lst

###

###

clean:	
	rm -f *~ *.o *.lst xmas2026.e7 zero_512.bin \
	bank0_routines.inc bank1_routines.inc bank2_routines.inc \
	bank3_routines.inc bank4_routines.inc bank5_routines.inc \
	bank6_routines.inc common_routines.inc
	cd bank0_title && make clean
	cd bank1_cc && make clean
	cd bank2_snowflake && make clean
#	cd bank3_knowthis && make clean
	cd bank4_scene && make clean
	cd bank5_credits && make clean
	cd bank6_music && make clean

