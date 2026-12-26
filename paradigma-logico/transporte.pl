transporte(aviao,sao_paulo,recife).
transporte(carro,sao_paulo,campinas).
transporte(onibus,sao_paulo,rio_de_janeiro).

viajar(Origem,Destino) :- transporte(_,Origem,Destino).
