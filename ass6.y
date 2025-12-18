%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex(void);

int error_count = 0;
int valid_while = 0;
%}

%token WHILE IF ELSE INT FLOAT
%token ID NUM
%token EQ NE LT LE GT GE
%token AND OR NOT
%token INC DEC

%right '='
%left OR
%left AND
%left EQ NE
%left LT LE GT GE
%left '+' '-'
%left '*' '/'
%right NOT UMINUS
%left INC DEC

%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%

program:
      stmt_list
      {
        printf("\n========== RESULT ==========\n");
        if (error_count == 0) {
            printf("SYNTAX VALID\n");
            printf(" Valid while statements: %d\n", valid_while);
        } else {
            printf("SYNTAX INVALID\n");
            printf(" Errors found: %d\n", error_count);
        }
        printf("============================\n");
      }
;

stmt_list:
      /* empty */
    | stmt_list stmt
;

stmt:
      compound_stmt
    | simple_stmt
;

compound_stmt:
    '{' stmt_list '}'
;

simple_stmt:
      while_stmt
    | if_stmt
    | expr_stmt
    | decl_stmt
    | error ';' { yyerror("Invalid statement"); yyerrok; }
;

while_stmt:
      WHILE '(' condition ')' simple_stmt
        {
            printf("Valid while statement\n");
            valid_while++;
        }
    | WHILE '(' condition ')' compound_stmt
        {
            printf("Valid while statement with block\n");
            valid_while++;
        }
    | WHILE '(' error ')' simple_stmt
        {
            yyerror("Invalid condition in while");
            yyerrok;
        }
    | WHILE '(' condition error simple_stmt
        {
            yyerror("Missing ')' in while");
            yyerrok;
        }
;

if_stmt:
      IF '(' condition ')' simple_stmt %prec LOWER_THAN_ELSE
    | IF '(' condition ')' simple_stmt ELSE simple_stmt
;

expr_stmt:
      expr ';'
    | ';'
;

decl_stmt:
      INT ID ';'
    | FLOAT ID ';'
    | INT ID '=' expr ';'
    | FLOAT ID '=' expr ';'
;

condition:
    expr
;

expr:
      ID
    | NUM
    | ID '=' expr
    | expr '+' expr
    | expr '-' expr
    | expr '*' expr
    | expr '/' expr
    | expr EQ expr
    | expr NE expr
    | expr LT expr
    | expr LE expr
    | expr GT expr
    | expr GE expr
    | expr AND expr
    | expr OR expr
    | NOT expr
    | '-' expr %prec UMINUS
    | ID INC
    | ID DEC
    | INC ID
    | DEC ID
    | '(' expr ')'
;

%%

void yyerror(const char *s) {
    fprintf(stderr, " ERROR: %s\n", s);
    error_count++;
}

int main(int argc, char **argv) {
    extern FILE *yyin;

    printf("====================================\n");
    printf(" C While Statement Syntax Validator\n");
    printf("====================================\n\n");

    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Cannot open file");
            return 1;
        }
        printf("Checking file: %s\n\n", argv[1]);
    } else {
        printf("Enter code (Ctrl+Z + Enter to finish):\n\n");
    }

    yyparse();

    if (argc > 1)
        fclose(yyin);

    return 0;
}
