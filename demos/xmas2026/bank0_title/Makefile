LINKER_SCRIPT = ../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address

all:	bank0_title.bin draw_routine.bin

###

bank0_title.bin:	bank0_title.o
	ld65 -o bank0_title.bin bank0_title.o -C $(LINKER_SCRIPT)/atari2600_1000.inc

bank0_title.o:	bank0_title.s ../zp.inc \
	checkers.s frame1_init.s frame2_init.s \
	text48.s draw_routine.bin
	ca65 -o bank0_title.o bank0_title.s -l bank0_title.lst

###

draw_routine.bin:	draw_routine.o
	ld65 -o draw_routine.bin draw_routine.o -C $(LINKER_SCRIPT)/atari2600_1900_raw.inc

draw_routine.o:	draw_routine.s draw_line.s
	ca65 -o draw_routine.o draw_routine.s -l draw_routine.lst

###

clean:	
	rm -f *~ *.o *.lst bank0_title.bin draw_routine.bin

