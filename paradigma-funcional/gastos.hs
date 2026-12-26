montarLista :: [(String, Float)] -> IO [(String, Float)]
montarLista lista = do 

                  putStrLn "Digite o item de gasto:"
                  item <- getLine

                  putStrLn "Digite o valor:"
                  valorStr <- getLine
                  let valor = read valorStr :: Float

                  putStrLn "Deseja adicionar mais um item? (s/n)"
                  resposta <- getLine

                  let novaLista = lista ++ [(item, valor)]

                  if resposta == "s" then 
                     montarLista novaLista
                  else 
                     return novaLista


exibirLista :: [(String, Float)] -> IO ()
exibirLista [] = return ()
exibirLista ((item, valor):xs) = do
         putStrLn (item ++ ": R$" ++ show valor)
         exibirLista xs

main :: IO ()
main = do

     putStrLn "Bem-vindo ao seu registro de gastos!"

     gastos <- montarLista []

     let totalGastos = sum (map snd gastos)
     
     putStrLn "Seus gastos foram:"
     exibirLista gastos
     putStrLn ("Gasto total: " ++ show totalGastos)

