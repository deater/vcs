LINKER_SCRIPT = ../../../linker_script
CALC_ADDRESS = ../../../utils/calc_address
PNG2PF = ../../../../utils/png2pf
PNG2SPRITE = ../../../../utils/png2sprite
PNG2OVERLAY = ../../../../utils/png2overlay
PNG2GRID  = ../../../../utils/png2grid

all:	vmw_prod.inc \
	vmw_logo_colors0.inc vmw_logo_colors1.inc \
	vmw_logo_colors2.inc vmw_logo_colors3.inc

###

vmw_prod.inc:	vmw_prod.png
	$(PNG2SPRITE) -n vmw_prod -s 0 -l 16 -w 2 -r 1 vmw_prod.png vmw_prod.inc

###

vmw_logo_colors0.inc:	vmw_logo0.png
	$(PNG2GRID) -n vmw_logo_colors0 vmw_logo0.png vmw_logo_colors0.inc

vmw_logo_colors1.inc:	vmw_logo1.png
	$(PNG2GRID) -n vmw_logo_colors1 vmw_logo1.png vmw_logo_colors1.inc

vmw_logo_colors2.inc:	vmw_logo2.png
	$(PNG2GRID) -n vmw_logo_colors2 vmw_logo2.png vmw_logo_colors2.inc

vmw_logo_colors3.inc:	vmw_logo3.png
	$(PNG2GRID) -n vmw_logo_colors3 vmw_logo3.png vmw_logo_colors3.inc

###

clean:	
	rm -f *~ *.o *.lst *.inc
