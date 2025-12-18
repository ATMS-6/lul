%{
#include "cal.tab.h"
#include <stdlib.h>
%}

DIGIT   [0-9]
LETTER  [a-z]

%%

{DIGIT}+        { yylval.ival = atoi(yytext); return NUMBER; }
{LETTER}        { yylval.var = yytext[0]; return IDENT; }
[ \t]+          ;                  /* ignore spaces/tabs */
\r?\n           { return EOL; }    /* newline ends input */
"="             { return ASSIGN; }
"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return MULTIPLY; }
"/"             { return DIVIDE; }
"("             { return LPAREN; }
")"             { return RPAREN; }
.               { return INVALID; }

%%

int yywrap(void) { return 1; }
