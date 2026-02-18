%{
#include <stdio.h>
%}

WS    [ \t]*
SIGN   [+-]?
DIG    [0-9]
INT    {DIG}+
NUM    {INT}(\.{INT})?|{INT}\.{INT}?
REAL   {SIGN}{NUM}
IMAG   {SIGN}{NUM}?[ij]
COMPLEX {SIGN}{NUM}[+-]{NUM}[ij]

%%

^{WS}{COMPLEX}{WS}$   { printf("ACEPTA\n"); }
.*\n                  { printf("NO ACEPTA\n"); }

%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
