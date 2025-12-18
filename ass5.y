%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex(void);

/* storage for variables */
int symtab[26];    /* only 'a' to 'z' supported */
%}

/* union for values */
%union {
    int ival;
    char var;
}

/* tokens */
%token <ival> NUMBER
%token <var>  IDENT
%token PLUS MINUS MULTIPLY DIVIDE LPAREN RPAREN EOL INVALID ASSIGN

/* typed nonterminals */
%type <ival> expr

/* precedence */
%left PLUS MINUS
%left MULTIPLY DIVIDE
%right UMINUS

%start input

%%

input:
      /* empty */
    | input line
    ;

line:
      EOL
    | expr EOL         { printf("Result: %d\n", $1); }
    | IDENT ASSIGN expr EOL
                        {
                            symtab[$1 - 'a'] = $3;
                            printf("%c = %d\n", $1, $3);
                        }
    | error EOL        { yyerror("Invalid input, skipping..."); yyclearin; }
    ;

expr:
      NUMBER                           { $$ = $1; }
    | IDENT                            { $$ = symtab[$1 - 'a']; }
    | expr PLUS expr                   { $$ = $1 + $3; }
    | expr MINUS expr                  { $$ = $1 - $3; }
    | expr MULTIPLY expr               { $$ = $1 * $3; }
    | expr DIVIDE expr
          {
            if ($3 == 0) {
                yyerror("Division by zero");
                $$ = 0;
            } else $$ = $1 / $3;
          }
    | MINUS expr %prec UMINUS          { $$ = -$2; }
    | LPAREN expr RPAREN               { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main(void) {
    printf("Calculator with variables (Ctrl+C to quit)\n");
    while (!feof(stdin)) {
        printf("> ");
        yyparse();
    }
    return 0;
}
