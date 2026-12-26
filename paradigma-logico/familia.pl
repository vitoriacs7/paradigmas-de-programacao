progenitor(jose, joao).

Irma(Irma,Irmao) :- progenitor(Pai,Irma), progenitor(Pai,Irmao), sexo(feminino,Irma), Irma \= Irmao.

Irmao(Irmao,Irma) :- progenitor(Pai,Irmao), progenitor(Pai,Irma), sexo(masculino,Irmao), Irmao \= Irma.

descendente(X,Y) :- progenitor(Y,X).
descendente(X,Y) :- progenitor(Z,X), descendente(Z,Y).

mae(Mae,Filho) :- progenitor(Mae,Filho), sexo(feminino,Mae).

pai(Pai,Filho) :- progenitor(Pai,Filho), sexo(masculino,Pai).

avo(Avo,Neto) :- progenitor(Pai,Neto), progenitor(Avo,Pai), sexo(masculino,Avo).

avoo(Avoo,Neto) :- progenitor(Mae,Neto), progenitor(Avoo,Mae), sexo(feminino,Avoo).

tio(Tio,Sobrinho) :- progenitor(Pai,Sobrinho), irmao(Tio,Pai).

tia(Tia,Sobrinho) :- progenitor(Pai,Sobrinho), irma(Tia,Pai).

primo(Primo,OutroPrimo) :- (tio(Tio,Primo); tia(Tia,Primo)), (progenitor(Tio,OutroPrimo); progenitor(Tia,OutroPrimo)).
