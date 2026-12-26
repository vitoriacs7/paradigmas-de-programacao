livro("Dom Quixote", "Miguel de Cervantes", 1605, disponivel).
livro("O Senhor dos Anéis", "J.R.R. Tolkien", 1954, disponivel).
livro("1984", "George Orwell", 1949, emprestado).
livro("A Metamorfose", "Franz Kafka", 1915, disponivel).
livro("O Pequeno Príncipe", "Antoine de Saint-Exupéry", 1943, 
emprestado).
livro("Harry Potter e a Pedra Filosofal", "J.K. Rowling", 1997, disponivel).
livro("A Revolução dos Bichos", "George Orwell", 1945, disponivel).

:- dynamic (livro/4).

livros_disponiveis(Livro) :- livro(Livro,_,_,disponivel).

autor(Autor,Livro) :- livro(Livro,Autor,_,_).

livros_por_ano(Ano,Livro) :- livro(Livro_,Ano,_).

disponibilidade(Livro,Status) :- livro(Livro,_,_,Status).

emprestar(Livro) :- livro(Livro,_,_,disponivel), retract(livro(Livro,Autor,Ano,disponivel)), assert(livro(Livro,Autor,Ano,emprestado)).



