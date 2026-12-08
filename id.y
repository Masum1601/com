
/* C declarations */
						
%{
	#include <stdio.h>
	#include <math.h>
	#define YYSTYPE int
	int yylex(void);
	void yyerror(const char *s);
%}


/* Bison declarations */
		
/*%start declaration	 define the start symble */	
		     
%token INT FLOAT CHAR ID   /* define token type for numbers */

%%	  	


/* Simple grammar rules */

program: 
	|program declaration
	;

declaration: TYPE ID1 ';'	{ 
					printf("\nValid Declaration\n");
					return 0;
				}


TYPE : INT	{ printf("\nTYPE -> int\n");}

     | FLOAT	{ printf("\nTYPE -> float\n");}

     | CHAR	{ printf("\nTYPE -> char\n"); }
     ;

ID1  : ID1 ',' ID	{ printf("\nID -> ID,first_id\n");}

     |ID		{ printf("\nID -> second_id\n");}
     ;
