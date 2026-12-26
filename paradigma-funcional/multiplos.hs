multiplos :: Int -> [Int]
multiplos x = [ m | m <- [1..100], m `mod` x == 0]

main :: IO ()
main = do 

    putStrLn "Digite o número: "
    numeroStr <- getLine
    let numero = read numeroStr :: Int

    let multiplosx = multiplos numero

    putStrLn ("Os multiplos entre 1 e 100 de " ++ show numero ++ " são : " ++ show multiplosx)