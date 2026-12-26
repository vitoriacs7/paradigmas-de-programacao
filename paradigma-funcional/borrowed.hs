type Person = String
type Book = String
type Database = [(Person, Book)]

exampleBase = 
    [("Alice", "Postman Pat"),
     ("Anna", "All Alone"),
     ("Alice", "Spot"),
     ("Rory", "Postman Pat")]



borrowed :: Database -> Book -> Bool -- recursão
borrowed [] _ = False
borrowed ((_, b):xs) book
    | b == book = true
    | otherwise = borrowed xs book

borrowed2 :: Database -> Book -> Bool -- funções de alta ordem
borrowed2 db book = any (\(_, b) -> b == book) db

borrowed3 :: Database -> Book -> Bool -- compreensão de listas
borrowed3 db book = not (null [p | (p, b) <- db, b == book])

