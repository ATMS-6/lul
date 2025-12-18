%{
#include <stdio.h>
%}

DIGIT      [0-9]
ID         [a-zA-Z_][a-zA-Z0-9_]*
INT_CONST  {DIGIT}+
FLOAT_CONST {DIGIT}+"."{DIGIT}+

%%


"int"           { printf("Keyword: int\n"); }
"float"         { printf("Keyword: float\n"); }
"char"          { printf("Keyword: char\n"); }
"if"            { printf("Keyword: if\n"); }
"else"          { printf("Keyword: else\n"); }
"while"         { printf("Keyword: while\n"); }
"for"           { printf("Keyword: for\n"); }
"return"        { printf("Keyword: return\n"); }
"void"          { printf("Keyword: void\n"); }


"main"          { printf("Function: main\n"); }
"printf"        { printf("Function: printf\n"); }
"scanf"         { printf("Function: scanf\n"); }


"="             { printf("Operator: =\n"); }
"=="            { printf("Operator: ==\n"); }
"+"             { printf("Operator: +\n"); }
"-"             { printf("Operator: -\n"); }
"*"             { printf("Operator: *\n"); }
"/"             { printf("Operator: /\n"); }
"%"             { printf("Operator: %%\n"); }
"++"            { printf("Operator: ++\n"); }
"--"            { printf("Operator: --\n"); }


">"             { printf("Relational Operator: >\n"); }
"<"             { printf("Relational Operator: <\n"); }
">="            { printf("Relational Operator: >=\n"); }
"<="            { printf("Relational Operator: <=\n"); }
"!="            { printf("Relational Operator: !=\n"); }


"&&"            { printf("Logical Operator: &&\n"); }
"||"            { printf("Logical Operator: ||\n"); }
"!"             { printf("Logical Operator: !\n"); }


"{"             { printf("Delimiter: {\n"); }
"}"             { printf("Delimiter: }\n"); }
"("             { printf("Delimiter: (\n"); }
")"             { printf("Delimiter: )\n"); }
"["             { printf("Delimiter: [\n"); }
"]"             { printf("Delimiter: ]\n"); }
";"             { printf("Delimiter: ;\n"); }
","             { printf("Delimiter: ,\n"); }


\"([^\"\n]*)\"  { printf("String Literal: %s\n", yytext); }


{FLOAT_CONST}   { printf("Float: %s\n", yytext); }
{INT_CONST}     { printf("Integer: %s\n", yytext); }


{ID}            { printf("Identifier: %s\n", yytext); }


"//".*          { printf("Single-line Comment: %s\n", yytext); }
"/"([^]|\+[^/])\+"/" { printf("Multi-line Comment\n"); }


[ \t\n]+        { /* ignore */ }


.               { printf("Unknown: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter a C program (Ctrl+D to end):\n");
    yylex();
    return 0;
}