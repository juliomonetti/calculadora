grammar SimpleLang;

// Regla inicial
prog: stat+ ;

// Sentencias
stat
    : decl
    | assign
    | expr ';'
    ;

// Declaraciones
decl
    : ('let' | 'var') ID ('=' expr)? ';'
    ;

// Asignaciones
assign
    : ID '=' expr ';'
    ;

// Expresiones (con precedencia correcta)
expr
    : expr op=('*' | '/') expr     # MulDiv
    | expr op=('+' | '-') expr     # AddSub
    | '(' expr ')'                 # Parens
    | ID                           # IdExpr
    | NUMBER                       # NumExpr
    ;

// Tokens léxicos
ID
    : [a-zA-Z_] [a-zA-Z]* 
    ;

NUMBER
    : [0-9]+
    ;

// Ignorar espacios
WS
    : [ \t\r\n]+ -> skip
    ;
