divisores :: Int -> [Int] 
divisores x = [d | d <- [1..x], x `mod` d == 0]

main :: IO ()
main = do 

     putStrLn "Digite um número: "
     numeroStr <- getLine 
     let numero = read numeroStr :: Int

     let divisoresx = divisores numero

     putStrLn ("Os dividores de " ++ show numero ++ " são: " ++ show divisoresx)
