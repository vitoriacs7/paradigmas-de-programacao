fibonacci :: Int -> Int
fibonacci 0 = 0
fibonacci 1 = 1
fibonacci n = fibonacci (n - 1) + fibonacci (n - 2)

exibirLista :: [Int] -> IO ()
exibirLista [] = return ()
exibirLista (x:xs) = do
      putStrLn (show x) -- print x
      exibirLista xs

main :: IO ()
main = do
     
     putStrLn "Digite a quantidade de termos da sequência de Fibonacci (máximo 20):"
     nStr <- getLine
     let n = read nStr :: Int

     if n > 20 || n < 0 then
        putStrLn "O número tem que ser >=0 e <=20."
     else do 

        let fibSequencia = map fibonacci [0 .. (n - 1)]
        let soma = sum fibSequencia

        putStrLn "A sequência de fibonacci é:"
        exibirLista fibSequencia
        putStrLn ("A soma dos termos gerados é: " ++ show soma)

        putStrLn ("Os primeiros " ++ show n ++ " números da sequência de Fibonacci são: " ++ show fibSequencia) -- forma alternativa onde a sequência sai no formato de lista 
     

