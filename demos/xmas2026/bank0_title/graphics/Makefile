LINKER_SCRIPT = ../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address
PNG2PF = ../../../../utils/png2pf
PNG2SPRITE = ../../../../utils/png2sprite
PNG2OVERLAY = ../../../../utils/png2overlay

all:	vmw_prod.inc


###

vmw_prod.inc:	vmw_prod.png
	$(PNG2SPRITE) -f -n vmw_prod -s 0 -l 16 -w 2 -r 1 vmw_prod.png vmw_prod.inc

###

clean:	
	rm -f *~ *.o *.lst ikt_pf.inc vmw_prod.inc

