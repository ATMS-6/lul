%{
#include <stdio.h>
%}

%%

[ \t\n]+                                        { /* skip whitespace */ }

[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}  { printf("Email ID: %s\n", yytext); }

[-]?([0-9]+(\.[0-9]+)?|\.[0-9]+)[eE][-+]?[0-9]+ { printf("Exponential Number: %s\n", yytext); }

-[0-9]+\.[0-9]+                                 { printf("Negative Real Number: %s\n", yytext); }

[0-9]+\.[0-9]+                                  { printf("Real Number: %s\n", yytext); }

-[0-9]+                                         { printf("Negative Integer: %s\n", yytext); }

[0-9]+                                          { printf("Integer: %s\n", yytext); }

==|!=|>=|<=|>|<                                 { printf("Relational Operator: %s\n", yytext); }

&&|\|\||!                                       { printf("Logical Operator: %s\n", yytext); }

\+|\-|\*|\/|%                                   { printf("Arithmetic Operator: %s\n", yytext); }

hello|hi|Hello|Hi                              { printf("Greeting: %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*                          { printf("Identifier or Word: %s\n", yytext); }

.                                               { printf("Unrecognized Token: %s\n", yytext); }
%%
int main() {
    printf("Enter input (Ctrl+D to end):\n");
    yylex();
    return 0;
}
int yywrap() {
    return 1;
}
