turma(t1, professor(carlos), [ana, bruno, clara]).
turma(t2, professor(mariana), [davi, eva, fernando]).
turma(t3, professor(julia), [gabriel, helena]).

professor_da_turma(Turma,Professor) :- turma(Turma,professor(Professor),_).

alunos_da_turma(Turma,Alunos) :- turma(Turma,_,Alunos).

aluno_pertence_a_turma(Aluno,Turma) :- turma(Turma,_,Alunos), member(Aluno,Alunos).