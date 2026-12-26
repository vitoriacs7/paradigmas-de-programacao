remover(X,[X|Y],Y).
remover(X,[Y|C],[Y|D]) :- remover(X,C,D).

inserir(X,L,L1) :- remover(X,L1,L).
membro2(X,L) :- remover(X,L,_).