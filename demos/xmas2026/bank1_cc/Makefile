LINKER_SCRIPT = ../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address

all:	bank1_cc.bin

###

bank1_cc.bin:	bank1_cc.o
	ld65 -o bank1_cc.bin bank1_cc.o -C $(LINKER_SCRIPT)/atari2600_1000.inc

bank1_cc.o:	bank1_cc.s ../zp.inc \
	../timing.inc frame1_init.s ehsteve.inc
	ca65 -o bank1_cc.o bank1_cc.s -l bank1_cc.lst

###

###

clean:	
	rm -f *~ *.o *.lst bank1_cc.bin

