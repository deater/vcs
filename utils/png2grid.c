/* for e7 10x20 grid mode */
/* in theory we can maybe do bigger grid, but right now */
/* hard-coded in various places :( */

/* assumes grid size of 30x8 in a 320x192 image */
/* and samples in the middle of them */
/* bottom 4 rows are ignored */

#include <stdio.h>
#include <stdlib.h>

#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <stdarg.h>

#include "loadpng.h"

/* Load up a 10x20 grid */

static void print_help(char *name) {
	fprintf(stderr,"Usage:\t%s [-n name] INFILE OUTFILE\n\n",name);
//	fprintf(stderr,"\t-g : generate background color data\n");
//	fprintf(stderr,"\t-2 : only draw every 2nd line\n");
//	fprintf(stderr,"\t-4 : only draw every 4th line\n");
//	fprintf(stderr,"\t-8 : only draw every 8th line\n");
//	fprintf(stderr,"\t-r : reverse top-to-bottom\n");
	fprintf(stderr,"\t-p : use PAL palette\n");
	fprintf(stderr,"\t-n name  : name to prepend to labels\n");
//	fprintf(stderr,"\t-b color : color to use for background (default 0)\n");
//	fprintf(stderr,"\t-y size  : vertical size\n");
	exit(-1);
}

static int which_line=0;

static void print_byte(FILE *outfile,int value,int which,int limit) {

	if (((which)%limit)==0) {
		fprintf(outfile,"\t.byte $%02X",value);
	}
	else {
		fprintf(outfile,",$%02X",value);
	}
	if (((which)%limit)==(limit-1)) {
		fprintf(outfile,"\t; %d\n",which_line);
		which_line++;
	}
}


/* Convert a 320x192 PNG to a 10x20 color grid */

int main(int argc, char **argv) {

	int row=0;
	int col=0;
	int skip=1;
	int color=0,autoalign=0;
	int c,debug=0;
	int reverse=0;

	char input_filename[BUFSIZ],output_filename[BUFSIZ];
	char *name=NULL;
	unsigned char *image;
	int xsize,ysize;
	FILE *outfile;


	/* Check command line arguments */
	while ((c = getopt (argc, argv,"248ab:gdhvn:pry:"))!=-1) {
		switch (c) {
		case 'a':
			autoalign=1;
			break;
		case 'n':
			name=strdup(optarg);
			break;
//		case 'b':
//			force_background=1;
//			background_color=strtod(optarg,NULL);
//			break;
//		case 'y':
//			custom_ysize=strtod(optarg,NULL);
//			break;
//		case 'g':
//			generate_bg=1;
//			break;
//		case 'p':
//			is_pal=1;
//			break;
//		case 'r':
//			reverse=1;
//			break;
		case 'd':
			fprintf(stderr,"DEBUG enabled\n");
			debug=1;
			break;
		case 'h':
			print_help(argv[0]);
			break;
		case 'v':
			print_help(argv[0]);
			break;
//		case '2':
//			skip=2;
//			break;
//		case '4':
//			skip=4;
//			break;
//		case '8':
//			skip=8;
//			break;
		}
	}

	if (optind==argc) {
		fprintf(stderr,"ERROR!  Must specify input file\n\n");
		return -1;
	}
	/* get argument 1, which is image name */
        strncpy(input_filename,argv[optind],BUFSIZ-1);

	/* Move to next argument */
	optind++;

	if (optind==argc) {
		fprintf(stderr,"ERROR!  Must specify output file!\n\n");
		return -1;
	}

	if (argv[optind][0]=='-') {
		outfile=stdout;
	}
	else {

		/* Grab output filename */
		strncpy(output_filename,argv[optind],BUFSIZ-1);


		outfile=fopen(output_filename,"w");
		if (outfile==NULL) {
			fprintf(stderr,"Error!  Could not open %s\n",output_filename);
			exit(-1);
		}
	}

	if (loadpng(input_filename,&image,&xsize,&ysize,PNG_WHOLETHING,1)<0) {
		fprintf(stderr,"Error loading png!\n");
		exit(-1);
	}

	if (debug) fprintf(stderr,"Skip = %d\n",skip);
	fprintf(stderr,"Loaded image %d by %d\n",xsize,ysize);
	if (reverse) fprintf(stderr,"+ Reversing image\n");

	if (ysize>192) {
		fprintf(stderr,"Y too big!\n");
		return -1;
	}

	/*****************************************/
	/* start output                          */
	/*****************************************/

	/* print background color */

	if (autoalign) {
		fprintf(outfile,".align $100\n");
	}

//	fprintf(outfile,"; Using background color $%02X\n",background_color);

//	if (custom_ysize) ysize=custom_ysize;

	fprintf(outfile,"%s:\n",name);

	color=0;
	for(row=0;row<20;row++) {
		for(col=0;col<10;col++) {
			color=image[(row*8+4)*xsize+(col*30+15)];
			if (debug) printf("Color at %d,%d (%d,%d)= %x\n",
				col,row,
				(col*30+15),(row*8+4),color);
			print_byte(outfile,color,col,10);
		}
	}
	fprintf(outfile,"\n");


	fclose(outfile);

	return 0;
}
