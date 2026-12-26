double :: [Int] -> [Int] -- recursão
double [] = []
double (x:xs) = (2 * x) : double xs