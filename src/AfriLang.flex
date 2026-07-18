import java_cup.runtime.Symbol;

%%

%class Lexer
%unicode
%cup
%line
%column

%{

private Symbol symbol(int type) {
    return new Symbol(type, yyline, yycolumn);
}

private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline, yycolumn, value);
}

%}

DIGIT=[0-9]
LETTER=[a-zA-Z]
ID={LETTER}({LETTER}|{DIGIT}|_)*
INT={DIGIT}+
DECIMAL={DIGIT}+"."{DIGIT}+
STRING=\"([^\"\\]|\\.)*\"

%%

"customer"      { return symbol(sym.CUSTOMER); }
"deposit"       { return symbol(sym.DEPOSIT); }
"into"          { return symbol(sym.INTO); }
"send"          { return symbol(sym.SEND); }
"from"          { return symbol(sym.FROM); }
"to"            { return symbol(sym.TO); }
"withdraw"      { return symbol(sym.WITHDRAW); }
"show"          { return symbol(sym.SHOW); }
"balance"       { return symbol(sym.BALANCE); }
"if"            { return symbol(sym.IF); }
"else"          { return symbol(sym.ELSE); }

">="            { return symbol(sym.GE); }
"<="            { return symbol(sym.LE); }
"=="            { return symbol(sym.EQ); }
"!="            { return symbol(sym.NE); }
">"             { return symbol(sym.GT); }
"<"             { return symbol(sym.LT); }

"+"             { return symbol(sym.PLUS); }
"-"             { return symbol(sym.MINUS); }
"*"             { return symbol(sym.TIMES); }
"/"             { return symbol(sym.DIVIDE); }

"="             { return symbol(sym.ASSIGN); }
";"             { return symbol(sym.SEMI); }

"("             { return symbol(sym.LPAREN); }
")"             { return symbol(sym.RPAREN); }

{DECIMAL}       { return symbol(sym.DECIMAL, Double.parseDouble(yytext())); }
{INT}           { return symbol(sym.INT, Integer.parseInt(yytext())); }
{STRING}        { return symbol(sym.STRING, yytext()); }
{ID}            { return symbol(sym.ID, yytext()); }

"//".*          { }

[ \t\r\n]+      { }

. {
    System.err.println(
        "Lexical error at line "
        + (yyline+1)
        + ", column "
        + (yycolumn+1)
        + ": Illegal character '" + yytext() + "'"
    );
}
