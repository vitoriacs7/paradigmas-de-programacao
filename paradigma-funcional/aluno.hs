listaNotas:: [(String, Float)] -> IO [(String, Float)]
listaNotas lista = do

    putStrLn "Digite o nome do aluno: "
    nome <- getLine

    putStrLn "Digite a nota do aluno: "
    notaStr <- getLine

    let nota = read notaStr :: Float

    putStrLn "Deseja adicionar outro aluno: (s/n)"
    resposta <- getLine 

    let novaLista = lista ++ [(nome, nota)]

    if resposta == "s" then
        listaNotas novaLista
    else 
        return novaLista


exibirLista :: [(String, Float)] -> IO ()
exibirLista [] = return ()
exibirLista ((nome, nota):xs) = do
    putStrLn (nome ++ ": " ++ show nota)
    exibirLista xs


main :: IO ()
main = do 

    putStrLn "Bem-vindo ao registro de notas dos alunos!"
    alunos <- listaNotas []

    putStrLn "Notas dos alunos: "
    exibirLista alunos

    let media = (sum ( map snd alunos)) / fromIntegral (length alunos)

    putStrLn ("Média da turma: " ++ show media) 