inverter(X,Y) :- aux([],X,Y).
aux(L,[],L).
aux(L,[X|Y],Z) :- aux([X|L],Y,Z). 