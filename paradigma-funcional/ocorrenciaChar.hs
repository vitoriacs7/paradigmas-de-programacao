ocorrenciaChar :: Char -> String -> Int
ocorrenciaChar _ [] = 0
ocorrenciaChar char (x:xs)  
       | char == x = 1 + ocorrenciaChar char xs
       | otherwise = ocorrenciaChar char xs

main :: IO ()
main = do

     putStrLn "Digite o texto:"
     texto <- getLine

     putStrLn "Digite o caractere a ser pesquisado:"
     caractere <- getChar

     let resultado = ocorrenciaChar caractere texto 

     putStrLn ("O caractere " ++ show caractere ++ " ocorre " ++ show resultado ++ " vez(es) no texto.") 

