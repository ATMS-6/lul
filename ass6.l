%{
#include "ass6.tab.h" /* must match the .y filename */
#include <stdio.h>
%}
%%
"while" { return WHILE; }
"if" { return IF; }
"else" { return ELSE; }
"int" { return INT; }
"float" { return FLOAT; }
"==" { return EQ; }
"!=" { return NE; }
"<=" { return LE; }
">=" { return GE; }
"<" { return LT; }
">" { return GT; }
"&&" { return AND; }
"||" { return OR; }
"!" { return NOT; }
"++" { return INC; }
"--" { return DEC; }
[0-9]+ { return NUM; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }
[ \t\n\r]+ ; /* ignore whitespace */
. { return yytext[0]; }
%%
int yywrap(void) {
return 1;
}
