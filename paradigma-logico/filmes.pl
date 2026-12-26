filme('Amnesia',suspense,'Nolan',2000,113).
filme('Babel',drama,'Inarritu',2006,142).
filme('Capote',drama,'Miller',2005,98) .
filme('Casablanca',romance,'Curtiz',1942,102).
filme('Matrix',ficcao,'Wachowsk',1999,136).
filme('Rebecca',suspense,'Hitchcock',1940,130).
filme('Shrek',aventura,'Adamson',2001,90).
filme('Sinais',ficcao,'Shymalan',2002,106).
filme('Spartacus',acao,'Kubrik',1960,184).
filme('Superman',aventura,'Donner',1978,143).
filme('Titanic',romance,'Cameron',1997,194).
filme('Tubarao',suspense,'Spielberg',1975,124).
filme('Volver',drama,'Almodóvar',2006,121).

dirigido_por(Titulo,Diretor) :- filme(Titulo,_,Diretor,_,_).

genero(Titulo,Genero) :- filme(Titulo,Genero,_,_,_).

ano_lancamento(Titulo,Ano) :- filme(Titulo,_,_,Ano,_).

inferior_a_100(Titulo) :- filme(Titulo,_,_,_,Duracao), Duracao < 100.

entre_anos(Titulo) :- filme(Titulo,_,_,Ano,_), Ano >= 2000, Ano =< 2005.

classico(Titulo) :- ano_lancamento(Titulo,Ano), Ano < 1980.


