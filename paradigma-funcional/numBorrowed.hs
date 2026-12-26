type Person = String
type Book = String
type Database = [(Person, Book)]

exampleBase = 
    [("Alice", "Postman Pat"),
     ("Anna", "All Alone"),
     ("Alice", "Spot"),
     ("Rory", "Postman Pat")]

numBorrowed :: Database -> Person -> Int -- recursão
numBorrowed [] _ = 0
numBorrowed ((p, _):xs) person
     | p == person = 1 + numBorrowed xs person
     | otherwise = numBorrowed xs person

numBorrowed2 :: Database -> Person -> Int -- funções de alta 
numBorrowed2 db person = length (filter(\(p, _) -> p == person) db)

numBorrowed3 :: Database -> Person -> Int -- compreensão de listas
numBorrowed3 db person = length [b | (p, b) <- db, p == person]