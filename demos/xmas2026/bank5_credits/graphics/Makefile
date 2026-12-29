LINKER_SCRIPT = ../../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address
PNG2PF = ../../../../utils/png2pf
PNG2SPRITE = ../../../../utils/png2sprite
PNG2OVERLAY = ../../../../utils/png2overlay
ZX02 = ~/research/6502_compression/zx02.git/build/zx02

all:	hot_jones_pf.inc hot_jones_overlay.inc \
	gp.inc vid.inc greets.inc holly.inc


###

hot_jones_overlay.inc:	hot_jones_overlay.png
	$(PNG2OVERLAY) -4 -o -n hj hot_jones_overlay.png hot_jones_overlay.inc

###

hot_jones_pf.inc:     hot_jones_pf.png
	$(PNG2PF) -a -4 -b 0x00 -n hj hot_jones_pf.png hot_jones_pf.inc

###

gp.inc:	gp.png
	$(PNG2SPRITE) -n gp -s 0 -l 84 -w 2 -r 2 gp.png gp.inc

###

vid.inc:	vid.png
	$(PNG2SPRITE) -n vid -s 0 -l 84 -w 2 -r 2 vid.png vid.inc

###

greets.inc:	greets.png
	$(PNG2SPRITE) -n greets -s 0 -l 84 -w 2 -r 2 greets.png greets.inc

###

holly.inc:	holly.png
	$(PNG2SPRITE) -n holly -s 0 -l 84 -w 2 -r 2 holly.png holly.inc



###

clean:	
	rm -f *~ *.o *.lst *.inc
