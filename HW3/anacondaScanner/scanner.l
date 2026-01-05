/*
 A scanner for a Anaconda integers. Outputs lines like
 "token: lexeme", for example "decimal_integer: +12".
*/

%option noyywrap

%{
#include <math.h>
%}

/* your definitions go here */
SIGN     [\+\-]
POSSX    [xX]
SPACE    [" "]
DDIGIT   [0-9]
HDIGIT   [a-fA-F0-9]
NONZEROH  [a-fA-F1-9]
ODIGIT   [0-7]
NONZEROO   [1-7]
NONZEROD [1-9]
ALPHA    [a-zA-Z]
ALPHANUM [a-zA-Z0-9]
ANSPACE [a-zA-Z0-9" "]
%%

#{ANSPACE}+   printf("%s \n", yytext);

[ \t\n]+        ;

{SIGN}?0{POSSX}(0|{NONZEROH}{HDIGIT}*)   printf("H: %s \n", yytext);

{SIGN}?0(0|{NONZEROO}{ODIGIT}*)      printf("O: %s \n", yytext);

{SIGN}?(0|{NONZEROD}{DDIGIT}*)   printf("D: %s \n", yytext);

[^ " "\t\n]+             printf("N: %s \n", yytext);

%%

int main(argc, argv)
  int argc; char **argv;
  {
    if (argc>1) yyin=fopen(argv[1],"r"); else yyin=stdin;
    yylex();
  }
