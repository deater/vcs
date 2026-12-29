LINKER_SCRIPT = ../../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address
PNG2PF = ../../../../utils/png2pf
PNG2SPRITE = ../../../../utils/png2sprite
PNG2OVERLAY = ../../../../utils/png2overlay
ZX02 = ~/research/6502_compression/zx02.git/build/zx02

all:	ehsteve_top.inc ehsteve_bottom.inc rfp_sprite.inc \
	rfp2_f0_sprite0.inc rfp2_f0_sprite1.inc \
	rfp2_f1_sprite0.inc rfp2_f1_sprite1.inc \
	rfp2_f2_sprite0.inc rfp2_f2_sprite1.inc \
	rfp2_f3_sprite0.inc rfp2_f3_sprite1.inc

###

ehsteve_top.inc:     ehsteve.png
	$(PNG2PF) -a -4 -b 0x00 -n es_top ehsteve.png ehsteve_top.inc

ehsteve_bottom.inc:     ehsteve.png
	$(PNG2PF) -a -4 -b 0x0e -n es_top ehsteve.png ehsteve_bottom.inc

###

rfp_sprite.inc:	rfp.png
	$(PNG2SPRITE) -c -n rfp_sprite -s 0 -l 24 -w 2 -r 1 rfp.png rfp_sprite.inc

###

# s=start line  l=end line w=width r=row  skip

rfp2_f0_sprite0.inc:	rfp2_f0.png
	$(PNG2SPRITE) -c -n rfp2_f0_sprite0 -s 28 -l 55 -w 4 -r 1 rfp2_f0.png rfp2_f0_sprite0.inc

rfp2_f0_sprite1.inc:	rfp2_f0.png
	$(PNG2SPRITE) -c -n rfp2_f0_sprite1 -s 56 -l 83 -w 2 -r 1 rfp2_f0.png rfp2_f0_sprite1.inc

####

rfp2_f1_sprite0.inc:	rfp2_f1.png
	$(PNG2SPRITE) -c -n rfp2_f1_sprite0 -s 28 -l 55 -w 4 -r 1 rfp2_f1.png rfp2_f1_sprite0.inc

rfp2_f1_sprite1.inc:	rfp2_f1.png
	$(PNG2SPRITE) -c -n rfp2_f1_sprite1 -s 56 -l 83 -w 2 -r 1 rfp2_f1.png rfp2_f1_sprite1.inc

####

rfp2_f2_sprite0.inc:	rfp2_f2.png
	$(PNG2SPRITE) -c -n rfp2_f2_sprite0 -s 28 -l 55 -w 4 -r 1 rfp2_f2.png rfp2_f2_sprite0.inc

rfp2_f2_sprite1.inc:	rfp2_f2.png
	$(PNG2SPRITE) -c -n rfp2_f2_sprite1 -s 56 -l 83 -w 2 -r 1 rfp2_f2.png rfp2_f2_sprite1.inc

####

rfp2_f3_sprite0.inc:	rfp2_f3.png
	$(PNG2SPRITE) -c -n rfp2_f3_sprite0 -s 28 -l 55 -w 4 -r 1 rfp2_f3.png rfp2_f3_sprite0.inc

rfp2_f3_sprite1.inc:	rfp2_f3.png
	$(PNG2SPRITE) -c -n rfp2_f3_sprite1 -s 56 -l 83 -w 2 -r 1 rfp2_f3.png rfp2_f3_sprite1.inc





###

clean:	
	rm -f *~ *.o *.lst *.inc
