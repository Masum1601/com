/* C declarations */

%{
	#include<stdio.h>
	int yylex(void);
	void yyerror(const char *s);
%}

/* Bison declarations */

%token EVEN ODD

/* Simple grammar rules */

%%

input:  EVEN	{ printf("\nEVEN NUMBER\n"); return 0; }

	|ODD	{ printf("\nODD NUMBER\n"); return 0; }
	; 