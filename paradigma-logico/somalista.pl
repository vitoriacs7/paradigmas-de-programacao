soma([],0).
soma([Cabeca|Cauda],Resultado) :- soma(Cauda,S1), Resultado is S1 + Cabeca.