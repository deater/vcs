LINKER_SCRIPT = ../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address

all:	bank2_snowflake.bin

###

bank2_snowflake.bin:	bank2_snowflake.o
	ld65 -o bank2_snowflake.bin bank2_snowflake.o -C $(LINKER_SCRIPT)/atari2600_1000.inc

bank2_snowflake.o:	bank2_snowflake.s ../zp.inc ../timing.inc
	ca65 -o bank2_snowflake.o bank2_snowflake.s -l bank2_snowflake.lst

###

###

clean:	
	rm -f *~ *.o *.lst bank2_snowflake.bin

