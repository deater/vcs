LINKER_SCRIPT = ../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address

all:	bank4_scene.bin draw_routine.bin

###

bank4_scene.bin:	bank4_scene.o
	ld65 -o bank4_scene.bin bank4_scene.o -C $(LINKER_SCRIPT)/atari2600_1000.inc

bank4_scene.o:	bank4_scene.s ../zp.inc \
	frame1_init.s draw_routine.bin
	ca65 -o bank4_scene.o bank4_scene.s -l bank4_scene.lst

###

draw_routine.bin:	draw_routine.o
	ld65 -o draw_routine.bin draw_routine.o -C $(LINKER_SCRIPT)/atari2600_1900_raw.inc

draw_routine.o:	draw_routine.s draw_line.s
	ca65 -o draw_routine.o draw_routine.s -l draw_routine.lst


###

###

clean:	
	rm -f *~ *.o *.lst bank4_scene.bin draw_routine.bin

