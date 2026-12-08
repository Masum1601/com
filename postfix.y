/* tcalc.y - a four function calculator */

%{
	#define YYSTYPE double /* yyparse() stack type */
	#include <malloc.h>
	#include <stdlib.h>
	#include <stdio.h>
	#include <math.h>
	void yyerror(const char *s);
	int yylex(void);
%}

/* BISON Declarations */

%token NEWLINE NUMBER PLUS MINUS SLASH ASTERISK LPAREN RPAREN

/* Grammar follows */

%%
input:	/* empty string */

	| input line
	;

line:	NEWLINE

	| exp NEWLINE	{ printf("\t%.10g\n",$1); }
	;

exp:      NUMBER		{ $$ = $1;         }

        | exp exp PLUS		{ $$ = $1 + $2;    }

        | exp exp MINUS		{ $$ = $1 - $2;    }

        | exp exp ASTERISK	{ $$ = $1 * $2;    }

        | exp exp SLASH		{ $$ = $1 / $2;    }
	;

%%

/* Additional C code */

/* Error processor for yyparse */

void yyerror (char const *s)
{
	fprintf (stderr, "%s\n", s);
}

/* The controlling function */

int main(void)
{
	yyparse();
	exit(0);
}