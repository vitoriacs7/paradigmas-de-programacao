isPalindromo :: String -> Bool
isPalindromo palavra = palavra == reverse palavra

main :: IO ()
main = do
      
    putStrLn "Digite a palavra (até 20 caracteres):"
    palavra <- getLine 

    if length palavra > 20 then
       putStrLn "A palavra excede o limite de 20 caracteres."
    else do 
       if isPalindromo palavra then
          putStrLn "A palavra é um palíndromo!" 
        else 
          putStrLn "A palavra não é palíndromo!"