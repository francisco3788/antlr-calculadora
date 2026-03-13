grammar Calculadora;

prog: expresion EOF ;

expresion
    : expresion ('*'|'/') expresion
    | expresion ('+'|'-') expresion
    | '(' expresion ')'
    | NUMBER
    ;

NUMBER : [0-9]+ ('.' [0-9]+)? ;
WS : [ \t\r\n]+ -> skip ;