type Titulo = String
type Categoria = String
type Tarefa = (Titulo, Categoria)

exibirLista :: [Tarefa] -> IO ()
exibirLista [] = return ()
exibirLista ((t,c):xs) = do
     putStrLn ("Titulo: " ++ t ++ " | Categoria: " ++ c)
     exibirLista xs


exibirTarefas :: [Titulo] -> IO ()
exibirTarefas [] = return ()
exibirTarefas (t:xs) = do
    putStrLn ("- " ++ t)
    exibirTarefas xs


menu :: [Tarefa] -> IO ()
menu lista = do

            putStrLn "Selecione uma opção:"
            putStrLn "1. Adicionar tarefa"
            putStrLn "2. Listar tarefas por categoria"
            putStrLn "3. Sair"
            putStrLn "Opção: "
            opcao <- getLine

            if opcao == "1" 
                then do
                   putStrLn "Digite o titulo da tarefa: "
                   titulo <- getLine

                   putStrLn "Digite a categoria da tarefa:"
                   categoria <- getLine

                   let novaLista = lista ++ [(titulo, categoria)]
                
                   putStrLn "Suas tarefas são: "
                   exibirLista novaLista

                   menu novaLista

            else if opcao == "2"
                then do 
                   putStrLn "Digite a categoria: "
                   categoriaStr <- getLine

                   let tarefasCategorizadas = [t | (t, c) <- lista, c == categoriaStr]
                
                   putStrLn ("Tarefas na categoria "  ++ show categoriaStr ++ ":")
                   exibirTarefas tarefasCategorizadas

                   menu lista
            else 
                putStrLn "Programa Encerrado."

main :: IO ()
main = do

    putStrLn "Bem-vindo às suas tarefas!"

    menu []