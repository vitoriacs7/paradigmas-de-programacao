main :: IO ()
main = do

    putStrLn "Digite o valor da P1:"
    p1Str <- getLine

    putStrLn "Digite o valor da p2:"
    p2Str <- getLine 

    putStrLn "Digite o valor do t1:"
    t1Str <- getLine

    putStrLn "Digite o valor do t2:"
    t2Str <- getLine

    let p1 = read p1Str :: Float
    let p2 = read p2Str :: Float

    let t1 = read t1Str :: Float
    let t2 = read t2Str :: Float

    let mp = (p1 + p2) / 2
    let mt = (t1 + t2) / 2
    let mf = (0.8 * mp) + (0.2 * mt)

    if mf >= 6.0 then 
       putStrLn "Aprovado!"
    else 
       putStrLn "Reprovado!" 