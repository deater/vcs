CC = gcc
CFLAGS = -g -Wall -O2

all:	png2pf png2overlay png2sprite png2compact png2grid \
	pad_rom rom_tool calc_address

###

loadpng.o:	loadpng.c loadpng.h
	$(CC) $(CFLAGS) -c loadpng.c

###

png2pf:		png2pf.o loadpng.o
	$(CC) $(LFLAGS) -o png2pf png2pf.o loadpng.o -lpng

png2pf.o:		png2pf.c loadpng.h
	$(CC) $(CFLAGS) -c png2pf.c

###

png2grid:		png2grid.o loadpng.o
	$(CC) $(LFLAGS) -o png2grid png2grid.o loadpng.o -lpng

png2grid.o:		png2grid.c loadpng.h
	$(CC) $(CFLAGS) -c png2grid.c


###

png2compact:		png2compact.o loadpng.o
	$(CC) $(LFLAGS) -o png2compact png2compact.o loadpng.o -lpng

png2compact.o:		png2compact.c loadpng.h
	$(CC) $(CFLAGS) -c png2compact.c


###

png2overlay:		png2overlay.o loadpng.o
	$(CC) $(LFLAGS) -o png2overlay png2overlay.o loadpng.o -lpng

png2overlay.o:		png2overlay.c loadpng.h
	$(CC) $(CFLAGS) -c png2overlay.c

###

png2sprite:		png2sprite.o loadpng.o
	$(CC) $(LFLAGS) -o png2sprite png2sprite.o loadpng.o -lpng

png2sprite.o:		png2sprite.c loadpng.h
	$(CC) $(CFLAGS) -c png2sprite.c


###

pad_rom:		pad_rom.o
	$(CC) $(LFLAGS) -o pad_rom pad_rom.o

pad_rom.o:		pad_rom.c
	$(CC) $(CFLAGS) -c pad_rom.c

###

rom_tool:		rom_tool.o
	$(CC) $(LFLAGS) -o rom_tool rom_tool.o

rom_tool.o:		rom_tool.c
	$(CC) $(CFLAGS) -c rom_tool.c

###

calc_address:		calc_address.o
	$(CC) $(LFLAGS) -o calc_address calc_address.o

calc_address.o:		calc_address.c
	$(CC) $(CFLAGS) -c calc_address.c




###

clean:		
		rm -f *~ *.o png2pf png2overlay png2sprite png2compact \
				png2grid pad_rom rom_tool calc_address


