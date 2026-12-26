main :: IO ()
main = do

    putStrLn "Digite seu nome: "
    nome <- getLine

    putStrln ("Olá " ++ nome ++ "!")

    putStrLn "Digite um número: "
    numeroStr <- getLine

    let numero = read numeroStr :: Int

    putStrLn ("Você digitou o número: " ++ show numero) -- putStrLn + show
    print ("Você digitou o número: " ++ numero) -- print (exibe qualquer valor)

    putStrLn "Digite um número de ponto flutuante: "
    numeroFloatStr <- getLine

    let numeroFloat = read numeroFloatStr :: Float

    putStrLn ("Você digitou o número de ponto flutuante: " ++ show numeroFloat) -- putStrLn + 
    print ("Você digitou o número de ponto flutuante: " ++ numeroFloat) -- print (exibe qualquer valor)

    putStrLn "Digite o primeiro número: "
    num1 <- getLine

    putStrLn "Digite o segundo número: "
    num2 <- getLine

    let resultado = (read num1 :: Int) + (read num2 :: Int)

    putStrLn ("O resultado da soma é: " ++ show resultado)
    