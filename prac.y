%{
  #include <stdio.h>
  void yyerror(char* );
  int yylex(void);
  int sym[26];
}%

%token INTEGER VARIABLE

%left '+','-'
%left '*','/'

%%
program:
        program stmt '\n'
        |/*NULL*/
        ;
stmt:
    expr  {printf("%d\n", $1);}
    |VARIABLE '=' expr {sym[$1]=$3;}
    ;
expr:INTEGER
    | VARIABLE {$$=sym[$1];}
    |expr '+' expr {$$=$1+$3;}
    |expr '-' expr {$$=$1-$3;}
    |expr '*' expr {$$=$1*$3;}
    |expr '/' expr {$$=$1/$3;}
    |'(' expr ')'  {$$=$2;}
    ;


%%

void yyerror(char *)
{
    fprintf(stderr,"%s\n",s)
}
int main()
{
    yyparse();
    return 0;
}