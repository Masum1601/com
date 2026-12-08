/*bison flex different file*/

/* C Declarations */

%option noyywrap

%{
	#include <stdio.h>
	#include "id.tab.h"	/* header for token defination */
	int yyparse(void);
%}

ID	[a-zA-z][a-zA-z0-9_]*


/*RE and Action*/

%%

[ \t\r\n]+    ;	
"int"	return(INT);
"char"	return(CHAR);
"float"	return(FLOAT);          
{ID}	return(ID);
[,;]	return(*yytext);	
.	{ printf("\nunknown character"); }
%%

/* user subroutines */

int main()
{
	printf("\nDeclaration : ");
	/*yyin = fopen("a.txt","r");*/
	yyparse();
	return 0;
}

void yyerror (char const *s)
{
	fprintf (stderr, "%s\n", s);
}

