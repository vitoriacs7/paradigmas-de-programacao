consecutivos(E1,E2,[E1,E2|Cauda]).
consecutivos(E1,E2,[_|Cauda]) :- consecutivos(E1,E2,Cauda).