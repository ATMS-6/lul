%{
#include <stdio.h>
#include <string.h>
%}

%%

(a|an|the)                    { printf("ARTICLE: %s\n", yytext); }

(I|we|you|he|she|it|they)     { printf("PRONOUN: %s\n", yytext); }

[0-9]+                        { printf("NUMBER: %s\n", yytext); }

[.,!?\"\'`(){};:]              { printf("PUNCTUATION: %s\n", yytext); }

(am|is|are|was|were)          { printf("AUX_VERB: %s\n", yytext); }

(went|came|saw|brought)       { printf("VERB(PAST-IRREGULAR): %s\n", yytext); }

[a-zA-Z]+ed                   { printf("VERB(PAST): %s\n", yytext); }

will[ \t]+[a-zA-Z]+           { printf("VERB(FUTURE): %s\n", yytext); }

[a-zA-Z]+es                   { printf("NOUN(PLURAL): %s\n", yytext); }

[a-zA-Z]+s                    { printf("NOUN(PLURAL): %s\n", yytext); }

[A-Z][a-zA-Z]*                { printf("NOUN: %s\n", yytext); }

[ \t\n]+                      { /* ignore */ }

[a-zA-Z]+                     { printf("WORD: %s\n", yytext); }

.                             { printf("UNKNOWN: %s\n", yytext); }

%%

int main(void) {
    printf("Lexical Analyzer for Subset of English Language\n");
    yylex();
    return 0;
}

int yywrap(void) {
    return 1;
}
