sumPairs :: [(Int, Int)] -> [Int]
sumPairs [] = []'
sumPairs ((a, b):xs) = (a + b) : sumPairs xs