aluno(joao, calculo).
aluno(maria, calculo).
aluno(joel, programacao).
aluno(joel, estrutura).
frequenta(joao, puc).
frequenta(maria, puc).
frequenta(joel, ufrj).
professor(carlos, calculo).
professor(ana_paula, estrutura).
professor(pedro, programacao).
funcionario(pedro, ufrj).
funcionario(ana_paula, puc).
funcionario(carlos, puc).

alunos_do_professor(Alunos,Professor) :- aluno(Alunos,Disciplina), professor(Professor,Disciplina).

associados(Pessoas,Universidade) :- frequenta(Pessoas,Universidade); funcionario(Pessoas,Universidade).

