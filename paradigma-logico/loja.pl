produto(maca,10,2.5). %produto, quantidade e valor
produto(banana,20,1.2).
produto(laranja,5,3.0).
produto(manga,2,4.0).
produto(kiwi,0,5.0).
produto(goiaba,15,2.5).
produto(limao,25,1.2).
produto(uva,8,5.0).
produto(melao,4,4.0).
produto(melancia,3,7.0).

:- dynamic(produto/3). % Permite alterar fatos produto/3 em tempo de execução

adicionar_estoque(Nome,NovaQuantidade) :- retract(produto(Nome,Quantidade,Preco)), NovaQuantidade is Quantidade + NovaQuantidade, assert(produto(Nome,NovaQuantidade,Preco)).

remover_estoque(Nome,QuantidadeRemovida) :- produto(Nome,Quantidade,_), Quantidade >= QuantidadeRemovida, retract(produto(Nome,Quantidade,Preco)), NovaQuantidade is Quantidade - QuantidadeRemovida, assert(produto(Nome,NovaQuantidade,Preco)).

atualizar_preco(Nome,NovoPreco) :- retract(produto(Nome,Quantidade,_)), assert(produto(Nome,Quantidade,NovoPreco)).

precisa_reabastecer(Nome) :- produto(Nome,Quantidade,_), Quantidade =< 5.

valor_total_estoque(ValorTotal) :- findall(ValorItem, (produto(_,Quantidade,Preco), ValorItem is Quantidade * Preco), Lista), sum_list(Lista, ValorTotal).