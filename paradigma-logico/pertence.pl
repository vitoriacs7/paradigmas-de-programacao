pertence(Elemento,[Elemento|_]).
pertence(Elemento,[_|Cauda]) :- pertence(Elemento,Cauda).

ultimo([Elemento],Elemento).
ultimo([_|Cauda],Elemento) :- ultimo(Cauda,Elemento).