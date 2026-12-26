comprimento([],0).
comprimento([_|Y],Resultado) :- comprimento(Y,C1), Resultado is C1 + 1.