maiores([],_,[]). % lista vazia
maiores([X|Y],N,[X|Z]) :- X > N, maiores(Y,N,Z). % se a cabeça é maior que o elemento mantem ela na lista e continua a recursão
maiores([X|Y],N,Z) :- X =< N, maiores(Y,N,Z). % se a cabeça é menor ou igual ao elemento, não mantem ela na lista e continua a recursão

  

