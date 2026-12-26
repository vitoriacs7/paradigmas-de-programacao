member :: [Int] -> Int -> Bool -- recursão
member [] _ = False
member (x:xs) n
     | x == n    = True
     | otherwise = member xs n

member2 :: [Int] -> Int -> Bool -- funções de alto padrão
member2 xs n = any (\x -> x == n) xs -- (== n ) xs

member3 :: [Int] -> Int -> Bool -- compreensão de listas
member3 xs n = not (null [x | x <- xs, x == n])

member4 :: [Int] -> Int -> Bool -- função de alto padrão
member4 xs n = or [ x == n | x <- xs]

member5 :: [Int] -> Int -> Bool -- função de alto padrão
member5 xs n = foldr (||) False [ x == n | x <- xs]