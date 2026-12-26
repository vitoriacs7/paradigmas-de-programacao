sales :: Int -> Int
sales 0 = 10
sales 1 = 20
sales 2 = 30
sales 3 = 40
sales 4 = 50
sales 5 = 60
sales n = 0

salesEqual :: Int -> Int -> Int
salesEqual s 0
    | sales 0 == s = 1
    | otherwise = 0
salesEqual s n
    | sales n == s = 1 + salesEqual s (n - 1)
    | otherwise = salesEqual s (n - 1)
    
