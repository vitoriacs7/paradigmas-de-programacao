listaCompras :: [String] -> IO [String]
listaCompras lista = do

    putStrLn "Digite o item comprado: "
    item <- getLine

    putStrLn "Deseja adicionar mais um item à lista: (s/n)"
    resposta <- getLine

    let novaLista = lista ++ [item]

    if resposta == "s" then
        listaCompras novaLista 
    else 
        return novaLista

exibirLista :: [String] -> IO ()
exibirLista [] = return ()
exibirLista (a:as) = do
    putStrLn a
    exibirLista as

main :: IO ()
main = do 

    putStrLn "Bem-vindo a sua lista de compras!"
    compras <- listaCompras []

    putStrLn "----- Lista de compras completa -----"
    exibirLista compras
    