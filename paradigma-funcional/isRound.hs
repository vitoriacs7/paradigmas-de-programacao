data Shape = Circle Float 
           | Rectangle Float Float 
           
Circle 4.9 :: Shape
Rectangle 4.2 2.0 :: Shape

isRound :: Shape -> Bool
isRound (Circle _) = True
isRound (Rectangle _ _) = False 

area :: Shape -> Float
area (Circle r) = pi * r * r
area (Rectangle h w) = h * w

