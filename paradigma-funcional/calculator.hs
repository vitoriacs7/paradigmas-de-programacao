calculator :: String -> Float -> Float -> Float
calculator "1" x y = x + y
calculator "2" x y = x - y
calculator "3" x y = x * y
calculator "4" x y = if y /= 0 then x / y else error "Divisão por zero!"
calculator _ _ _ = error "Operação inválida!"


main :: IO ()
main = do

    putStrLn "Bem-vindo à calculadora em Haskell!"

    putStrLn "Escolha uma operação:"
    putSrtLn "1. Adição (+)"
    putStrLn "2. Subtração (-)"
    putStrLn "3. Multiplicação (*)"
    putStrLn "4. Divisão (/)"

    putStrLn "Digite o número da operação escolhida:"
    operacaoStr <- getLine

    putStrLn "Digite o primeiro número:"
    num1Str <- getLine

    putStrLn "Digite o segundo número:"
    num2Str <- getLine

    let num1 = read num1Str :: Float
    let num2 = read num2Str :: Float
    let resultado = calculator operacaoStr num1 num2

    putStrLn ("O resultado da operação é: " ++ show resultado)
