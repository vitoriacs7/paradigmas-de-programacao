membro(X,[X|C]).
membro(X,[_|C]) :- membro(X,C).