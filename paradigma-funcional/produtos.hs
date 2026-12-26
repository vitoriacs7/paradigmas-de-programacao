type Nome = String
type Preco = Float
type Produto = (Nome, Preco)

exibirLista :: [Produto] -> IO ()
exibirLista [] = return ()
exibirLista ((nome, preco):xs) = do
    putStrLn ("- " ++ nome ++ " [R$ " ++ show preco ++ "]")
    exibirLista xs

menu :: [Produto]-> IO ()
menu lista = do 

           putStrLn "Selecione uma opção:"
           putStrLn "1. Adicionar produto"
           putStrLn "2. Listar produtos"
           putStrLn "3. Sair"
           putStrLn "Opção: "
           opcao <- getLine 
        
           if opcao == "1"
            then do
                putStrLn "Digite o nome do produto:"
                nome <- getLine

                putStrLn "Digite o preço do produto:"
                precoStr <- getLine
                let preco = read precoStr :: Float

                let novaLista = lista ++ [(nome, preco)]

                putStrLn "Produto adicionado com sucesso!"

                menu novaLista
            else if opcao == "2"
                then do 
                    putStrLn "Produtos cadastrados:"
                    exibirLista lista

                    menu lista
            else 
                putStrLn "Programa Encerrado."

main :: IO ()
main = do

    putStrLn "Bem-vindo à sua lista de compras!"
    menu []



