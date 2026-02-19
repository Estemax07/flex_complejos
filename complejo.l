%option noyywrap

%{
#include <stdio.h>

static void print_result(int ok) {
    printf(ok ? "ACEPTA\n" : "NO ACEPTA\n");
}
%}

/* espacios */
WS      [ \t]*

/* signo */
SIGN    [+-]

/* real con notación científica opcional */
DIG     [0-9]
INT     {DIG}+
FRAC1   {INT}\.{INT}
FRAC2   \.{INT}
REAL0   ({FRAC1}|{FRAC2}|{INT})
EXP     ([eE]{SIGN}?{INT})
REAL    {SIGN}?{REAL0}{EXP}?

/* unidad imaginaria */
IMAG    [iIjJ]

%%
^{WS}\n                                         { print_result(0); }

^{WS}{REAL}{WS}[+-]{WS}{REAL}{WS}{IMAG}{WS}\n    { print_result(1); }

^{WS}{REAL}{WS}{IMAG}{WS}\n                      { print_result(1); }

^.*\n                                            { print_result(0); }
%%

int main(int argc, char **argv) {
    if (argc != 2) {
        fprintf(stderr, "Uso: %s archivo.txt\n", argv[0]);
        return 1;
    }

    FILE *f = fopen(argv[1], "r");
    if (!f) {
        perror("No se pudo abrir el archivo");
        return 1;
    }

    yyin = f;
    yylex();
    fclose(f);
    return 0;
}
